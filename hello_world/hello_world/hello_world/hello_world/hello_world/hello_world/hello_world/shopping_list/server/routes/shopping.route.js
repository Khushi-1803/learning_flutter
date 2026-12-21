import express from 'express';
import ShoppingList from '../models/shopping_list.models.js';
const router = express.Router();

// Get all shopping list items
router.get('/', async(req, res) => {
    try {
        const shoppingListItems = await ShoppingList.find();
        res.status(200).json(shoppingListItems);
    } catch (error) {
        res.status(500).json({ message: error.message });

    }
});

// Create a new shopping list item
router.post('/', async (req, res) => {
  try {
    console.log('POST REQUEST RECEIVED:', req.body);
    const { id, name, quantity, category } = req.body;
    const newItem = new ShoppingList({ id, name, quantity, category });
    const savedItem = await newItem.save();

    console.log('ITEM SAVED TO MONGODB:', savedItem);

    res.status(201).json(savedItem);
  } catch (error) {
    console.error('POST ERROR:', error);
    res.status(500).json({ message: error.message });
  }
});

//delete a shopping list item by id
router.delete('/:id', async(req,res)=> {
    try {
        const { id } = req.params;
        const deletedItem = await ShoppingList.findOneAndDelete({ id });
         if (!deletedItem) {
      return res.status(404).json({
        message: 'Item not found',
      });
    }
        res.status(200).json({ message: 'Item deleted successfully' });
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
})
export default router;