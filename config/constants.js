/**
 * Allowed values for dropdowns.
 * IMPORTANT: these MUST match the CHECK constraints in your CREATE TABLE script.
 * If your DDL uses different words, change them here (one place only).
 */
module.exports = {
  AVAILABILITY: ['Available', 'Busy', 'Unavailable'],           // Freelancer.availability_status
  PROFICIENCY: ['Beginner', 'Intermediate', 'Advanced', 'Expert'], // FreelancerSkill.proficiency_level
  CLIENT_TYPES: ['Individual', 'Organization'],                  // Client.client_type
};
