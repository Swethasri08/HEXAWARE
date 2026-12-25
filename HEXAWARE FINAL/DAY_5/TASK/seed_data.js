// Run collections.js first, then execute this file with mongosh.
// The CRUD examples are designed to run once in a clean TMS_DB database.

const tms = db.getSiblingDB("TMS_DB");

// Insert one course document and then multiple course documents.
tms.course_content.insertOne({
  course_id: 201,
  title: "Python Foundations",
  level: "beginner",
  duration_hours: 30,
  modules: ["Syntax", "Control Flow", "Functions"],
  archived: false
});

tms.course_content.insertMany([
  {
    course_id: 202,
    title: "Java Fundamentals",
    level: "beginner",
    duration_hours: 36,
    modules: ["Classes", "Collections", "Exceptions"],
    archived: false
  },
  {
    course_id: 203,
    title: "Database Fundamentals",
    level: "intermediate",
    duration_hours: 24,
    modules: ["Relational Design", "SQL", "MongoDB"],
    archived: false
  },
  {
    course_id: 299,
    title: "Retired Spreadsheet Basics",
    level: "beginner",
    duration_hours: 4,
    modules: ["Worksheets"],
    archived: true
  }
]);

// Insert one feedback document and then multiple feedback documents.
tms.learner_feedback.insertOne({
  learner_id: 1001,
  learner_name: "Amit Verma",
  course_id: 201,
  rating: 5,
  feedback: "Clear examples and a useful pace.",
  reviewed: false
});

tms.learner_feedback.insertMany([
  {
    learner_id: 1002,
    learner_name: "Nisha Rao",
    course_id: 201,
    rating: 4,
    feedback: "The exercises helped me practise functions.",
    reviewed: false
  },
  {
    learner_id: 1003,
    learner_name: "Ravi Kumar",
    course_id: 202,
    rating: 3,
    feedback: "Good introduction; I would like one more lab.",
    reviewed: false
  },
  {
    learner_id: 1004,
    learner_name: "Sara Iyer",
    course_id: 203,
    rating: 2,
    feedback: "The query examples moved a little quickly.",
    reviewed: false
  },
  {
    learner_id: 1005,
    learner_name: "Dev Patel",
    course_id: 203,
    rating: 1,
    feedback: "I had trouble accessing the practice database.",
    reviewed: false
  }
]);

tms.activity_log.insertMany([
  {
    event_id: "EVT-001",
    learner_id: 1001,
    action: "course_started",
    occurred_at: ISODate("2026-12-14T09:00:00Z"),
    details: { course_id: 201, source: "learning_portal" }
  },
  {
    event_id: "EVT-002",
    learner_id: 1002,
    action: "lesson_completed",
    occurred_at: ISODate("2026-12-15T11:30:00Z"),
    details: { course_id: 201, module: "Control Flow" }
  },
  {
    event_id: "EVT-003",
    learner_id: 1003,
    action: "assessment_submitted",
    occurred_at: ISODate("2026-12-16T14:15:00Z"),
    details: { course_id: 202, assessment: "Java Quiz 1" }
  },
  {
    event_id: "EVT-DELETE-DEMO",
    learner_id: 1005,
    action: "temporary_demo_event",
    occurred_at: ISODate("2026-12-17T08:00:00Z"),
    details: { purpose: "Demonstrate deleteOne" }
  }
]);

// Read all documents and one selected document from each collection.
print("All course content:");
tms.course_content.find().forEach(printjson);
print("All learner feedback:");
tms.learner_feedback.find().forEach(printjson);
print("All activity log entries:");
tms.activity_log.find().forEach(printjson);

print("One course document:");
printjson(tms.course_content.findOne({ course_id: 201 }));

// Filter examples using $gt, $lt, and $eq.
print("Feedback ratings greater than 3:");
tms.learner_feedback.find({ rating: { $gt: 3 } }).forEach(printjson);
print("Feedback ratings less than 3:");
tms.learner_feedback.find({ rating: { $lt: 3 } }).forEach(printjson);
print("Java course content (course_id equal to 202):");
tms.course_content.find({ course_id: { $eq: 202 } }).forEach(printjson);

// Update one document and update multiple documents.
print("updateOne result:");
printjson(tms.course_content.updateOne(
  { course_id: 201 },
  { $set: { last_updated: ISODate("2026-12-18T12:00:00Z") } }
));

print("updateMany result:");
printjson(tms.learner_feedback.updateMany(
  { reviewed: false },
  { $set: { reviewed: true } }
));

// Delete one activity and multiple low-rated feedback documents.
print("deleteOne result:");
printjson(tms.activity_log.deleteOne({ event_id: "EVT-DELETE-DEMO" }));

print("deleteMany result:");
printjson(tms.learner_feedback.deleteMany({ rating: { $lt: 3 } }));

// Remove the one explicitly archived sample course; three active course
// documents remain after the demonstration.
print("deleteMany archived-course cleanup result:");
printjson(tms.course_content.deleteMany({ archived: true }));

// Insert a valid document into the schema-validated collection.
tms.validated_feedback.insertOne({
  learner_id: NumberInt(1001),
  rating: NumberInt(5),
  feedback: "The schema validation example was easy to follow."
});
print("Valid feedback document:");
printjson(tms.validated_feedback.findOne({ learner_id: NumberInt(1001) }));

// This document must be rejected because rating is outside the allowed range.
try {
  tms.validated_feedback.insertOne({
    learner_id: NumberInt(1002),
    rating: NumberInt(8),
    feedback: "This rating is intentionally invalid."
  });
  print("Unexpected: invalid rating was accepted.");
} catch (error) {
  print("Expected schema validation error for rating 8:");
  print(error.message);
}
