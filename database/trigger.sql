-- Trigger: Store product history after a new product is inserted

DROP TRIGGER IF EXISTS after_product_insert;

DELIMITER //

CREATE TRIGGER after_product_insert
AFTER INSERT ON products
FOR EACH ROW
BEGIN
    INSERT INTO product_logs
        (product_name, product_price, action_type, description)
    VALUES
        (
            NEW.product_name,
            NEW.price,
            'INSERT',
            CONCAT(
                'New product added: ', NEW.product_name,
                ', Price: ', NEW.price
            )
        );
END //

DELIMITER ;

-- Trigger: Store product price history after an update

DROP TRIGGER IF EXISTS after_product_update;

DELIMITER //

CREATE TRIGGER after_product_update
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    INSERT INTO product_logs
        (product_name, old_price, new_price, action_type, description)
    VALUES
        (
            NEW.product_name,
            OLD.price,
            NEW.price,
            'UPDATE',
            CONCAT(
                'Product price updated: ', OLD.price,
                ' -> ', NEW.price
            )
        );
END //

DELIMITER ;

-- Trigger: Store product history after deletion

DROP TRIGGER IF EXISTS after_delete_product;

DELIMITER //

CREATE TRIGGER after_delete_product
AFTER DELETE ON products
FOR EACH ROW
BEGIN
    INSERT INTO product_logs
        (product_name, product_price, action_type, description)
    VALUES
        (
            OLD.product_name,
            OLD.price,
            'DELETE',
            CONCAT(
                'Product deleted: ', OLD.product_name,
                ', Last Price: ', OLD.price
            )
        );
END //

DELIMITER ;