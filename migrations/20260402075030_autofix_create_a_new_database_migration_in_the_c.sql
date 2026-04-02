-- AutoFix migration
-- UP

-- Step 1: Update existing records where base_price is 0 to a small positive value
UPDATE products
SET base_price = 0.01
WHERE base_price = 0;

-- Step 2: Add CHECK constraint to enforce base_price > 0 (idempotent via DO block)
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM information_schema.table_constraints
    WHERE table_name = 'products'
      AND constraint_name = 'chk_products_base_price_positive'
      AND constraint_type = 'CHECK'
  ) THEN
    ALTER TABLE products
      ADD CONSTRAINT chk_products_base_price_positive CHECK (base_price > 0);
  END IF;
END;
$$;

-- Step 3: Change the default value of base_price from 0 to 0.01 to prevent zero defaults
ALTER TABLE products
  ALTER COLUMN base_price SET DEFAULT 0.01;

-- DOWN

-- Step 3 rollback: Restore the original default of 0
ALTER TABLE products
  ALTER COLUMN base_price SET DEFAULT 0;

-- Step 2 rollback: Drop the CHECK constraint if it exists
DO $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM information_schema.table_constraints
    WHERE table_name = 'products'
      AND constraint_name = 'chk_products_base_price_positive'
      AND constraint_type = 'CHECK'
  ) THEN
    ALTER TABLE products
      DROP CONSTRAINT chk_products_base_price_positive;
  END IF;
END;
$$;

-- Step 1 rollback: Note — reverting data changes is intentionally omitted
-- as restoring base_price to 0 would reintroduce the ZeroDivisionError condition.
-- If a full rollback is required, manually identify and reset affected rows.
