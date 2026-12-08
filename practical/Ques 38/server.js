
const express = require("express");
const mongoose = require("mongoose");
const app = express();

app.use(express.json());
app.use(express.static(__dirname));

mongoose.connect("mongodb://127.0.0.1:27017/quizDB");

const Quiz = mongoose.model("Quiz", {
  question: String,
  options: [String],
  answer: Number
});

app.post("/add", async (req,res) => {
  await Quiz.create(req.body);
  res.send("Question Added");
});

app.get("/quiz", async (req,res) => {
  res.json(await Quiz.find().select("-answer"));
});

app.post("/submit", async (req,res) => {
  let q = await Quiz.find();
  let score = req.body.answers.filter((a,i) =>
    q[i] && q[i].answer === a
  ).length;
  res.json({score});
});

app.listen(3000, () => console.log("Quiz Running"));
