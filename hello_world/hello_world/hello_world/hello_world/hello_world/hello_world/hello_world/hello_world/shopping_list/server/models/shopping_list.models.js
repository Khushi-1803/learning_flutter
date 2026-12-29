// import mongoose from 'mongoose';
// import Category from './category.model.js';

// const shoppingListSchema = new mongoose.Schema({
//     id: String,
//     name: String,
//     quantity: Number,
//     category: Category
// });

// const ShoppingList = mongoose.model(
//     'ShoppingList',
//     shoppingListSchema
// );

// export default ShoppingList;


import mongoose from 'mongoose';
import categorySchema from './category.model.js';

const shoppingListSchema = new mongoose.Schema({
  id: {
    type: String,
    required: true,
  },
  name: {
    type: String,
    required: true,
  },
  quantity: {
    type: Number,
    required: true,
  },
  category: {
    type: categorySchema,
    required: true,
  },
});

const ShoppingList = mongoose.model(
  'ShoppingList',
  shoppingListSchema
);

export default ShoppingList;
