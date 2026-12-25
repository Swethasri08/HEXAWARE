// Run with mongosh. Creates the collections used by seed_data.js.
// Run once per fresh TMS_DB database.

const tms = db.getSiblingDB("TMS_DB");

tms.createCollection("course_content");
tms.createCollection("learner_feedback");
tms.createCollection("activity_log");

tms.createCollection("validated_feedback", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["learner_id", "rating", "feedback"],
      properties: {
        learner_id: {
          bsonType: "int",
          description: "Required integer learner identifier."
        },
        rating: {
          bsonType: "int",
          minimum: 1,
          maximum: 5,
          description: "Required integer rating from 1 through 5."
        },
        feedback: {
          bsonType: "string",
          description: "Required feedback text."
        }
      }
    }
  },
  validationAction: "error"
});

print("Created course_content, learner_feedback, activity_log, and validated_feedback in TMS_DB.");
