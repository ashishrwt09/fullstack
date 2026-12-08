
const express = require("express");
const mongoose = require("mongoose");
const app = express();

app.use(express.json());
app.use(express.static(__dirname));

mongoose.connect("mongodb://127.0.0.1:27017/expenseDB");

const Expense = mongoose.model("Expense", {
  name: String,
  amount: Number,
  date: {type:Date, default:Date.now}
});

app.post("/add", async (req,res) => {
  res.json(await Expense.create(req.body));
});

app.get("/expenses", async (req,res) => {
  res.json(await Expense.find());
});

app.put("/update/:id", async (req,res) => {
  res.json(await Expense.findByIdAndUpdate(
    req.params.id,req.body,{new:true}
  ));
});

app.delete("/delete/:id", async (req,res) => {
  await Expense.findByIdAndDelete(req.params.id);
  res.send("Deleted");
});

app.get("/export", async (req,res) => {
  let d=await Expense.find();
  let csv="Name,Amount\n"+
  d.map(x=>`${x.name},${x.amount}`).join("\n");
  res.attachment("expenses.csv").send(csv);
});

app.listen(3000,()=>console.log("Expense Running"));
