// Day 5 Practical Assessment: MongoDB
// Run with mongosh, for example:
// mongosh "mongodb://localhost:27017" --file Day_5/Task/Day5_Practical_Assessment.mongosh.js

const tms = db.getSiblingDB("TMS_Practical");

tms.createCollection("learner_feedback");
tms.createCollection("activity_log");

// Insert one feedback document, then insert two more.
tms.learner_feedback.insertOne({
  learner_id: 1001,
  learner_name: "Aarav Sharma",
  feedback: "The SQL examples were clear and practical.",
  rating: 5
});

tms.learner_feedback.insertMany([
  {
    learner_id: 1002,
    learner_name: "Diya Patel",
    feedback: "The MongoDB CRUD exercises were useful.",
    rating: 4
  },
  {
    learner_id: 1003,
    learner_name: "Kabir Rao",
    feedback: "I would like more practice with queries.",
    rating: 3
  }
]);

tms.activity_log.insertMany([
  {
    user_id: 1001,
    action: "completed_course",
    activity_date: ISODate("2026-12-18T09:30:00Z"),
    details: "Completed SQL Server Fundamentals."
  },
  {
    user_id: 1002,
    action: "submitted_feedback",
    activity_date: ISODate("2026-12-18T10:15:00Z"),
    details: "Submitted feedback for the database practical."
  },
  {
    user_id: 1003,
    action: "joined_session",
    activity_date: ISODate("2026-12-18T11:00:00Z"),
    details: "Joined the MongoDB CRUD session."
  }
]);

// Display all documents in both collections.
tms.learner_feedback.find().forEach(printjson);
tms.activity_log.find().forEach(printjson);

// Find feedback with a rating greater than 3.
tms.learner_feedback.find({ rating: { $gt: 3 } }).forEach(printjson);

// Update one feedback record and verify it.
tms.learner_feedback.updateOne(
  { learner_id: 1002 },
  { $set: { feedback: "The MongoDB CRUD exercises were very useful.", rating: 5 } }
);
tms.learner_feedback.find({ learner_id: 1002 }).forEach(printjson);

// Delete one feedback record and verify it is gone.
tms.learner_feedback.deleteOne({ learner_id: 1003 });
tms.learner_feedback.find().forEach(printjson);

// Create an additional collection with JSON Schema validation.
tms.createCollection("course_catalog", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["course_name", "fee"],
      properties: {
        course_name: {
          bsonType: "string",
          description: "Course name is required and must be a string."
        },
        fee: {
          bsonType: ["double", "int", "long", "decimal"],
          minimum: 0.01,
          description: "Fee is required and must be a positive number."
        }
      }
    }
  },
  validationAction: "error"
});

// A valid document demonstrates the accepted schema.
tms.course_catalog.insertOne({
  course_name: "SQL Server Fundamentals",
  fee: 4750.00
});
tms.course_catalog.find().forEach(printjson);

// This invalid document is rejected because course_name is missing and fee is not positive.
// Catch and print the server validation error so the script can continue.
try {
  tms.course_catalog.insertOne({ fee: -10 });
  print("Unexpected: invalid course document was accepted.");
} catch (error) {
  print("Expected schema validation error:");
  print(error.message);
}
