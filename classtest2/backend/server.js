const express = require('express');
const cors = require('cors');

const app = express();
const PORT = 5000;

// Middleware
app.use(express.json());

// Q7: Enable CORS for React frontend (localhost:3000 / localhost:5173)
app.use(cors({
  origin: ['http://localhost:3000', 'http://localhost:5173']
}));

// In-memory Book data (Q4)
let books = [
  { id: 1, title: 'The Great Gatsby', author: 'F. Scott Fitzgerald' },
  { id: 2, title: '1984', author: 'George Orwell' }
];

// Q3: Custom Middleware for Authentication
const requireAuth = (req, res, next) => {
  const apiKey = req.headers['x-api-key'];
  if (!apiKey || apiKey !== 'secret123') {
    return res.status(401).json({ error: 'Unauthorized: Invalid or missing API key' });
  }
  next();
};

// --- ROUTES ---

// Q4: GET /api/books (Public - list all books)
app.get('/api/books', (req, res) => {
  res.status(200).json(books);
});

// Q5: GET /api/books/:id (Fixed bug with 404 handling)
app.get('/api/books/:id', (req, res) => {
  const book = books.find(b => b.id == req.params.id);
  if (!book) {
    return res.status(404).json({ error: 'Book not found' });
  }
  res.status(200).json({ title: book.title });
});

// Q3 & Q4: POST /api/books (Protected with requireAuth)
app.post('/api/books', requireAuth, (req, res) => {
  const { title, author } = req.body;
  if (!title || !author) {
    return res.status(400).json({ error: 'Title and author are required' });
  }

  const newBook = {
    id: books.length > 0 ? Math.max(...books.map(b => b.id)) + 1 : 1,
    title,
    author
  };

  books.push(newBook);
  res.status(201).json(newBook);
});

// Q4: DELETE /api/books/:id (404 if not found)
app.delete('/api/books/:id', (req, res) => {
  const bookId = parseInt(req.params.id, 10);
  const index = books.findIndex(b => b.id === bookId);

  if (index === -1) {
    return res.status(404).json({ error: `Book with id ${bookId} not found` });
  }

  const deletedBook = books.splice(index, 1)[0];
  res.status(200).json({ message: 'Book deleted successfully', book: deletedBook });
});

app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});