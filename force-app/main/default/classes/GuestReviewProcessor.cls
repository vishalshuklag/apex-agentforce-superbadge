public class GuestReviewProcessor {
    
    
    
    //TO-DO Build out Invocable method processReviews with label and description
    @InvocableMethod(label='Process Guest Reviews' description='Processes guest reviews and creates related records')
    public static List<GuestReviewResponse> processReviews(List<GuestReviewRequest> requests){

        GuestReviewResponse response = new GuestReviewResponse();
        
        Contact inputContact = requests[0].contact;
        Experience__c inputExperience = requests[0].experience;
        String inputReview = requests[0].review;
        String inputRating = requests[0].rating;
        
        //TO-DO Insert Guest_Review__c record with contact (Contact__c), experience (Experience__c), rating (Rating__c), and review (Comments__c) variables in the processReviews method
        
        //TO-DO Add exception handling code with a try-catch block
        
        //[OPTIONAL] Call CampaignMemberController.createCampaignMemberforRelatedCampaigns() in processReviews method 
        
        //TO-DO Set the output variable response.message from GuestReviewResponse
        
        try {
            Guest_Review__c guestReview = new Guest_Review__c(
                Contact__c = inputContact.Id,
                Experience__c = inputExperience.Id,
                Rating__c = inputRating,
                Comments__c = inputReview
            );

            Database.insert(guestReview, false, AccessLevel.USER_MODE);
            response.message = 'Guest review created successfully';

            CampaignMemberController.createCampaignMemberforRelatedCampaigns(
                new Map<Id, Contact>{ inputContact.Id => inputContact }
            );
        } catch (DmlException dmlexc) {
            response.message = 'Error creating guest review: ' + dmlexc.getMessage();
        } catch (Exception exc) {
            response.message = 'An unexpected error occurred: ' + exc.getMessage();
        }
        return new List<GuestReviewResponse> { response };
        
    }
    
    // TODO:: All variables should have the required parameter set to true. 
    // Add an appropriate description parameter for each of the variables.
    public class GuestReviewRequest{
        //TO-DO Build out GuestReviewRequest class with Invocable variables
        @InvocableVariable(label= 'Contact' description='The contact submitting the review' required=true )
        public Contact contact;
        
        @InvocableVariable(label= 'Experience' description='The experience associated with the review' required=true )
        public Experience__c experience;
        
        @InvocableVariable(label= 'Review' description='The review comments' required=true)
        public String review;
        
        @InvocableVariable(label= 'Rating' description='The rating associated with the review' required=true)
        public String rating;
        
    }
        
    public class GuestReviewResponse{
        //TO-DO Build out GuestReviewResponse class with Invocable variables
        
        /**
         * Use the Output variable String message and define the label parameter as status. 
         * Include the description parameter for the message variable.
         */
        @InvocableVariable(label='Status' description='The status message of the review processing')
        public String message;
        
    }    
    
}