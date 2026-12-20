import express from 'express';
import connectDB from './config/db.js';
import shoppingRouter from './routes/shopping.route.js';



const app = express();
const Port = 5000;

app.use(express.json());
app.use('/api/shopping-list', shoppingRouter);

async function startServer() {
  try {
    await connectDB();
    app.listen(Port,()=> {
        console.log(`Server is running on port ${Port}`);
    })
  } catch (error) {
    console.error('Failed to start server:', error.message);
    process.exit(1);
  }
}

startServer();
