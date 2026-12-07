
import mongoose from 'mongoose';

const categorySchema = new mongoose.Schema(
  {
    title: {
      type: String,
      required: true,
      enum: [
        'Vegetables',
        'Fruit',
        'Meat',
        'Dairy',
        'Carbs',
        'Sweets',
        'Spices',
        'Convenience',
        'Hygiene',
        'Other',
      ],
    },

    color: {
      type: String,
      required: true,
    },
  },
  {
    _id: false,
  }
);

export default categorySchema;
