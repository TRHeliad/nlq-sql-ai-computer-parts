CREATE TABLE `Part`(
    `part_id` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `type_id` BIGINT UNSIGNED NOT NULL,
    `designer_id` BIGINT UNSIGNED NOT NULL,
    `name` VARCHAR(255) NOT NULL,
    `release_date` DATE NOT NULL,
	FOREIGN KEY (`type_id`) REFERENCES `PartType`(`type_id`),
	FOREIGN KEY (`designer_id`) REFERENCES `Designer`(`designer_id`)
);

CREATE TABLE `PartType`(
    `type_id` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL
);

CREATE TABLE `Designer`(
    `designer_id` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL
);

CREATE TABLE `DesignerPartType`(
    `designer_id` BIGINT UNSIGNED,
    `type_id` BIGINT UNSIGNED,
	PRIMARY KEY (`designer_id`, `type_id`),
	FOREIGN KEY (`designer_id`) REFERENCES `Designer`(`designer_id`),
	FOREIGN KEY (`designer_id`) REFERENCES `PartType`(`type_id`)
);

CREATE TABLE `ListingPriceUpdate`(
    `listing_id` BIGINT UNSIGNED,
    `date` DATE,
    `price` DECIMAL(8, 2) NOT NULL,
    PRIMARY KEY (`listing_id`, `date`),
	FOREIGN KEY (`listing_id`) REFERENCES `PartListing`(`listing_id`)
);

CREATE TABLE `Retailer`(
    `retailer_id` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL
);

CREATE TABLE `PartListing`(
    `listing_id` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `retailer_id` BIGINT NOT NULL,
    `part_id` BIGINT NOT NULL,
    `name` VARCHAR(255) NOT NULL,
    `creation_date` DATE NOT NULL,
	FOREIGN KEY(`retailer_id`) REFERENCES `Retailer`(`retailer_id`),
	FOREIGN KEY(`part_id`) REFERENCES `Part`(`part_id`)
);

CREATE TABLE `ListingDaySales`(
    `listing_id` BIGINT UNSIGNED AUTO_INCREMENT,
    `date` DATE NOT NULL,
    `sales` BIGINT NOT NULL,
    PRIMARY KEY (`listing_id`, `date`),
	FOREIGN KEY(`listing_id`) REFERENCES `PartListing`(`listing_id`)
);