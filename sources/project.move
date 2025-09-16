module MyModule::CollegeApplicationVerifier {
    use aptos_framework::signer;
    use std::string::{Self, String};

    /// Struct representing a college application verification
    struct ApplicationRecord has store, key {
        student_name: String,        // Name of the student
        college_name: String,        // Name of the college
        application_id: String,      // Unique application identifier
        is_verified: bool,          // Verification status
        verification_timestamp: u64, // When the verification was done
    }

    /// Error codes
    const E_APPLICATION_NOT_FOUND: u64 = 1;
    const E_ALREADY_VERIFIED: u64 = 2;

    /// Function to submit a new college application for verification
    public fun submit_application(
        student: &signer, 
        student_name: String, 
        college_name: String, 
        application_id: String
    ) {
        let application = ApplicationRecord {
            student_name,
            college_name,
            application_id,
            is_verified: false,
            verification_timestamp: 0,
        };
        move_to(student, application);
    }

    /// Function for college to verify the submitted application
    public fun verify_application(
        college_verifier: &signer, 
        student_address: address, 
        verification_timestamp: u64
    ) acquires ApplicationRecord {
        // Borrow the application record from student's account
        let application = borrow_global_mut<ApplicationRecord>(student_address);
        
        // Check if already verified
        assert!(!application.is_verified, E_ALREADY_VERIFIED);
        
        // Update verification status
        application.is_verified = true;
        application.verification_timestamp = verification_timestamp;
    }
}