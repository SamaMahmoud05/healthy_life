-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 03, 2026 at 12:56 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `healthy_care_clinic`
--

CREATE DATABASE IF NOT EXISTS `healthy_care_clinic` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `healthy_care_clinic`;

-- --------------------------------------------------------

--
-- Table structure for table `allergy`
--

CREATE TABLE `allergy` (
  `allergy_name` varchar(100) NOT NULL,
  `allergen_group` varchar(100) DEFAULT NULL,
  `severity` varchar(50) DEFAULT NULL,
  `reaction_type` varchar(100) DEFAULT NULL,
  `cross_reactive_with` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `appointment`
--

CREATE TABLE `appointment` (
  `appointment_id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `schedule_id` int(11) DEFAULT NULL,
  `scheduled_at` datetime DEFAULT NULL,
  `duration_min` int(11) DEFAULT NULL,
  `appointment_type` varchar(100) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `batchexpiry`
--

CREATE TABLE `batchexpiry` (
  `batch_id` int(11) NOT NULL,
  `inventory_id` int(11) DEFAULT NULL,
  `supply_order_item_id` int(11) DEFAULT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `received_date` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `quantity_remaining` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `branch`
--

CREATE TABLE `branch` (
  `branch_id` int(11) NOT NULL,
  `branch_name` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `opening_hours` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client`
--

CREATE TABLE `client` (
  `client_id` int(11) NOT NULL,
  `assigned_coach_id` int(11) DEFAULT NULL,
  `allergy_notes` varchar(500) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `activity_level` varchar(50) DEFAULT NULL,
  `medical_notes` text DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clientallergy`
--

CREATE TABLE `clientallergy` (
  `client_id` int(11) NOT NULL,
  `allergy_name` varchar(100) NOT NULL,
  `diagnosed_date` date DEFAULT NULL,
  `carries_epipen` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clientdisease`
--

CREATE TABLE `clientdisease` (
  `client_id` int(11) NOT NULL,
  `chronic_disease_name` varchar(100) NOT NULL,
  `diagnosed_date` date DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clientgoal`
--

CREATE TABLE `clientgoal` (
  `goal_id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `goal_type` varchar(100) DEFAULT NULL,
  `target_value` decimal(10,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `target_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `coach_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clientrestriction`
--

CREATE TABLE `clientrestriction` (
  `client_id` int(11) NOT NULL,
  `restriction_name` varchar(100) NOT NULL,
  `start_date` date DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clientsubscription`
--

CREATE TABLE `clientsubscription` (
  `subscription_id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `package_id` int(11) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `auto_renew` tinyint(1) DEFAULT NULL,
  `paused_until` date DEFAULT NULL,
  `meals_remaining` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dailymealdispatch`
--

CREATE TABLE `dailymealdispatch` (
  `dispatch_id` int(11) NOT NULL,
  `meal_id` int(11) DEFAULT NULL,
  `kitchen_id` int(11) DEFAULT NULL,
  `delivery_id` int(11) DEFAULT NULL,
  `dispatch_date` date DEFAULT NULL,
  `quantity_prepared` int(11) DEFAULT NULL,
  `quantity_dispatched` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery`
--

CREATE TABLE `delivery` (
  `delivery_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `delivery_staff_id` int(11) DEFAULT NULL,
  `route_id` int(11) DEFAULT NULL,
  `scheduled_date` date DEFAULT NULL,
  `delivered_time` datetime DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `proof_of_delivery` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deliveryroute`
--

CREATE TABLE `deliveryroute` (
  `route_id` int(11) NOT NULL,
  `kitchen_id` int(11) NOT NULL,
  `delivery_staff_id` int(11) NOT NULL,
  `route_name` varchar(100) DEFAULT NULL,
  `area_covered` varchar(255) DEFAULT NULL,
  `route_date` date DEFAULT NULL,
  `est_distance_km` decimal(10,2) DEFAULT NULL,
  `est_duration_min` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deliverystaff`
--

CREATE TABLE `deliverystaff` (
  `staff_id` int(11) NOT NULL,
  `vehicle_type` varchar(50) DEFAULT NULL,
  `vehicle_plate` varchar(30) DEFAULT NULL,
  `driving_license_no` varchar(100) DEFAULT NULL,
  `is_available` tinyint(1) DEFAULT NULL,
  `zone` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deliverystaffphone`
--

CREATE TABLE `deliverystaffphone` (
  `staff_id` int(11) NOT NULL,
  `phone_num` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dietaryrestriction`
--

CREATE TABLE `dietaryrestriction` (
  `restriction_name` varchar(100) NOT NULL,
  `restriction_type` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `strictness_level` varchar(50) DEFAULT NULL,
  `is_temporary` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dietplan`
--

CREATE TABLE `dietplan` (
  `plan_id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `planner_id` int(11) DEFAULT NULL,
  `medical_record_id` int(11) DEFAULT NULL,
  `diet_type_name` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `daily_calorie_target` decimal(10,2) DEFAULT NULL,
  `approval_status` varchar(50) DEFAULT NULL,
  `approved_by` varchar(100) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `diet_type_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dietplanmeal`
--

CREATE TABLE `dietplanmeal` (
  `plan_meal_id` int(11) NOT NULL,
  `plan_id` int(11) DEFAULT NULL,
  `meal_id` int(11) DEFAULT NULL,
  `diet_type_name` varchar(100) DEFAULT NULL,
  `day_number` int(11) DEFAULT NULL,
  `meal_slot` varchar(50) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dietplanner`
--

CREATE TABLE `dietplanner` (
  `staff_id` int(11) NOT NULL,
  `qualification` varchar(150) DEFAULT NULL,
  `specialization` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `diettype`
--

CREATE TABLE `diettype` (
  `diet_type_id` int(11) NOT NULL,
  `diet_type_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `disease`
--

CREATE TABLE `disease` (
  `chronic_disease_name` varchar(100) NOT NULL,
  `icd_code` varchar(20) DEFAULT NULL,
  `disease_name` varchar(100) DEFAULT NULL,
  `severity_level` varchar(50) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `dietary_notes` text DEFAULT NULL,
  `is_chronic` tinyint(1) DEFAULT NULL,
  `requires_special_diet` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `diseaserestriction`
--

CREATE TABLE `diseaserestriction` (
  `chronic_disease_name` varchar(100) NOT NULL,
  `restriction_name` varchar(100) NOT NULL,
  `rule_note` text DEFAULT NULL,
  `is_mandatory` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doctor`
--

CREATE TABLE `doctor` (
  `staff_id` int(11) NOT NULL,
  `license_no` varchar(100) DEFAULT NULL,
  `specialty` varchar(100) DEFAULT NULL,
  `consultation_fee` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doctorschedule`
--

CREATE TABLE `doctorschedule` (
  `schedule_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `day_of_week` varchar(20) DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `slot_minutes` int(11) DEFAULT NULL,
  `is_available` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `healthassessment`
--

CREATE TABLE `healthassessment` (
  `assessment_id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `assessment_date` date DEFAULT NULL,
  `weight_kg` decimal(6,2) DEFAULT NULL,
  `height_cm` decimal(6,2) DEFAULT NULL,
  `bmi` decimal(6,2) DEFAULT NULL,
  `bmr` decimal(8,2) DEFAULT NULL,
  `tdee` decimal(8,2) DEFAULT NULL,
  `blood_pressure` varchar(30) DEFAULT NULL,
  `heart_rate` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `assessed_by_staff_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `healthcoach`
--

CREATE TABLE `healthcoach` (
  `staff_id` int(11) NOT NULL,
  `certification` varchar(150) DEFAULT NULL,
  `specialization` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ingredient`
--

CREATE TABLE `ingredient` (
  `ingredient_id` int(11) NOT NULL,
  `ingredient_name` varchar(100) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `unit` varchar(30) DEFAULT NULL,
  `calories_per_100g` decimal(10,2) DEFAULT NULL,
  `is_vegan` tinyint(1) DEFAULT NULL,
  `is_vegetarian` tinyint(1) DEFAULT NULL,
  `is_gluten_free` tinyint(1) DEFAULT NULL,
  `is_organic` tinyint(1) DEFAULT NULL,
  `contains_traces_of_allergens` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ingredientallergy`
--

CREATE TABLE `ingredientallergy` (
  `ingredient_id` int(11) NOT NULL,
  `allergy_name` varchar(100) NOT NULL,
  `reaction_type` varchar(100) DEFAULT NULL,
  `energy_value` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ingredientsubstitute`
--

CREATE TABLE `ingredientsubstitute` (
  `substitute_id` int(11) NOT NULL,
  `ingredient_id` int(11) DEFAULT NULL,
  `substitute_ingredient_id` int(11) DEFAULT NULL,
  `conversion_ratio` decimal(10,3) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `inventory_id` int(11) NOT NULL,
  `kitchen_id` int(11) DEFAULT NULL,
  `ingredient_id` int(11) DEFAULT NULL,
  `quantity_on_hand` decimal(10,2) DEFAULT NULL,
  `reorder_level` decimal(10,2) DEFAULT NULL,
  `last_updated` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice`
--

CREATE TABLE `invoice` (
  `invoice_id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL,
  `invoice_date` date DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `tax_amount` decimal(10,2) DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoicelineitem`
--

CREATE TABLE `invoicelineitem` (
  `line_item_id` int(11) NOT NULL,
  `invoice_id` int(11) DEFAULT NULL,
  `subscription_id` int(11) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT NULL,
  `line_total` decimal(10,2) DEFAULT NULL,
  `gift_card_code` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kitchen`
--

CREATE TABLE `kitchen` (
  `kitchen_id` int(11) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `location` varchar(150) DEFAULT NULL,
  `daily_capacity` int(11) DEFAULT NULL,
  `is_certified` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kitchenstaff`
--

CREATE TABLE `kitchenstaff` (
  `kitchen_staff_id` int(11) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `kitchen_id` int(11) DEFAULT NULL,
  `station_role` varchar(100) DEFAULT NULL,
  `assigned_station` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `labtestresult`
--

CREATE TABLE `labtestresult` (
  `lab_result_id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `test_name` varchar(100) DEFAULT NULL,
  `test_date` date DEFAULT NULL,
  `result_value` decimal(10,2) DEFAULT NULL,
  `unit` varchar(30) DEFAULT NULL,
  `normal_range` varchar(100) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `record_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meal`
--

CREATE TABLE `meal` (
  `meal_id` int(11) NOT NULL,
  `category_code` varchar(50) DEFAULT NULL,
  `meal_name` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `calories` int(11) DEFAULT NULL,
  `calories_per_100g` decimal(8,2) DEFAULT NULL,
  `protein_g` decimal(8,2) DEFAULT NULL,
  `carbs_g` decimal(8,2) DEFAULT NULL,
  `fat_g` decimal(8,2) DEFAULT NULL,
  `is_vegan` tinyint(1) DEFAULT NULL,
  `is_vegetarian` tinyint(1) DEFAULT NULL,
  `is_gluten_free` tinyint(1) DEFAULT NULL,
  `is_halal` tinyint(1) DEFAULT NULL,
  `recipe_info` text DEFAULT NULL,
  `prep_time` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mealdiettype`
--

CREATE TABLE `mealdiettype` (
  `meal_name` varchar(100) DEFAULT NULL,  -- duplicates meal_id; optional so a mapping needs only the two keys
  `diet_type_id` int(11) NOT NULL,
  `meal_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mealingredient`
--

CREATE TABLE `mealingredient` (
  `meal_id` int(11) NOT NULL,
  `ingredient_id` int(11) NOT NULL,
  `quantity` decimal(10,2) DEFAULT NULL,
  `unit` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mealorder`
--

CREATE TABLE `mealorder` (
  `order_id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `diet_plan_id` int(11) DEFAULT NULL,
  `order_date` datetime DEFAULT NULL,
  `expected_delivery_date` date DEFAULT NULL,
  `delivery_address` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mealreview`
--

CREATE TABLE `mealreview` (
  `review_id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `meal_id` int(11) DEFAULT NULL,
  `order_item_id` int(11) DEFAULT NULL,
  `rating` tinyint(4) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `review_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `medicalrecord`
--

CREATE TABLE `medicalrecord` (
  `record_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `appointment_id` int(11) NOT NULL,
  `visit_date` date DEFAULT NULL,
  `diagnosis` text DEFAULT NULL,
  `treatment` text DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orderitem`
--

CREATE TABLE `orderitem` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `meal_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `special_instructions` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `payment_id` int(11) NOT NULL,
  `invoice_id` int(11) DEFAULT NULL,
  `client_id` int(11) DEFAULT NULL,
  `transaction_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `method` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `payment_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `progressrecord`
--

CREATE TABLE `progressrecord` (
  `record_id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `recorded_by_coach_id` int(11) DEFAULT NULL,
  `record_date` date DEFAULT NULL,
  `weight_kg` decimal(8,2) DEFAULT NULL,
  `body_fat_pct` decimal(8,2) DEFAULT NULL,
  `waist_cm` decimal(8,2) DEFAULT NULL,
  `hips_cm` decimal(8,2) DEFAULT NULL,
  `chest_cm` decimal(8,2) DEFAULT NULL,
  `subcutaneous_fat` decimal(8,2) DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `restrictioningredient`
--

CREATE TABLE `restrictioningredient` (
  `restriction_name` varchar(100) NOT NULL,
  `ingredient_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staff_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `supervisor_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `role` varchar(50) DEFAULT NULL,
  `staff_type` varchar(50) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `hire_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staff_id`, `user_id`, `supervisor_id`, `name`, `role`, `staff_type`, `salary`, `hire_date`) VALUES
(1, 1, NULL, 'Demo Staff', 'doctor', 'doctor', 11.00, '2026-12-12');

-- --------------------------------------------------------

--
-- Table structure for table `staffshift`
--

CREATE TABLE `staffshift` (
  `shift_id` int(11) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `shift_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `shift_type` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stocktransaction`
--

CREATE TABLE `stocktransaction` (
  `transaction_id` int(11) NOT NULL,
  `inventory_id` int(11) DEFAULT NULL,
  `batch_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `transaction_type` varchar(50) DEFAULT NULL,
  `quantity` decimal(10,2) DEFAULT NULL,
  `transaction_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscriptionpackage`
--

CREATE TABLE `subscriptionpackage` (
  `package_id` int(11) NOT NULL,
  `package_name` varchar(100) NOT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `duration_days` int(11) DEFAULT NULL,
  `meals_per_week` int(11) DEFAULT NULL,
  `includes_coaching` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `supplier_id` int(11) NOT NULL,
  `supplier_name` varchar(100) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `payment_terms` varchar(255) DEFAULT NULL,
  `is_organic_certified` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplieringredient`
--

CREATE TABLE `supplieringredient` (
  `supplier_id` int(11) NOT NULL,
  `ingredient_id` int(11) NOT NULL,
  `unit_price` decimal(10,2) DEFAULT NULL,
  `min_order_qty` int(11) DEFAULT NULL,
  `lead_time_days` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplyorder`
--

CREATE TABLE `supplyorder` (
  `supply_order_id` int(11) NOT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `kitchen_id` int(11) DEFAULT NULL,
  `ordered_by_staff_id` int(11) DEFAULT NULL,
  `order_date` date DEFAULT NULL,
  `expected_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplyorderitem`
--

CREATE TABLE `supplyorderitem` (
  `supply_order_item_id` int(11) NOT NULL,
  `supply_order_id` int(11) DEFAULT NULL,
  `ingredient_id` int(11) DEFAULT NULL,
  `quantity` decimal(10,2) DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT NULL,
  `received_qty` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `user_type` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `full_name`, `email`, `password_hash`, `phone`, `user_type`, `is_active`, `created_at`) VALUES
(1, 'Demo Staff', 'demo.staff@example.com', '!disabled-no-login!', '01000000000', 'staff', 1, '2026-12-17 13:28:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `allergy`
--
ALTER TABLE `allergy`
  ADD PRIMARY KEY (`allergy_name`);

--
-- Indexes for table `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`appointment_id`),
  ADD KEY `fk_appointment_client` (`client_id`),
  ADD KEY `fk_appointment_staff` (`staff_id`),
  ADD KEY `fk_appointment_schedule` (`schedule_id`);

--
-- Indexes for table `batchexpiry`
--
ALTER TABLE `batchexpiry`
  ADD PRIMARY KEY (`batch_id`),
  ADD KEY `fk_batchexpiry_inventory` (`inventory_id`),
  ADD KEY `fk_batchexpiry_supplyorderitem` (`supply_order_item_id`);

--
-- Indexes for table `branch`
--
ALTER TABLE `branch`
  ADD PRIMARY KEY (`branch_id`);

--
-- Indexes for table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`client_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `uq_client_user` (`user_id`),
  ADD KEY `fk_client_healthcoach` (`assigned_coach_id`);

--
-- Indexes for table `clientallergy`
--
ALTER TABLE `clientallergy`
  ADD PRIMARY KEY (`client_id`,`allergy_name`),
  ADD KEY `fk_ca_allergy` (`allergy_name`);

--
-- Indexes for table `clientdisease`
--
ALTER TABLE `clientdisease`
  ADD PRIMARY KEY (`client_id`,`chronic_disease_name`),
  ADD KEY `fk_cd_disease` (`chronic_disease_name`);

--
-- Indexes for table `clientgoal`
--
ALTER TABLE `clientgoal`
  ADD PRIMARY KEY (`goal_id`),
  ADD KEY `fk_clientgoal_client` (`client_id`),
  ADD KEY `fk_clientgoal_coach` (`coach_id`);

--
-- Indexes for table `clientrestriction`
--
ALTER TABLE `clientrestriction`
  ADD PRIMARY KEY (`client_id`,`restriction_name`),
  ADD KEY `fk_cr_restriction` (`restriction_name`);

--
-- Indexes for table `clientsubscription`
--
ALTER TABLE `clientsubscription`
  ADD PRIMARY KEY (`subscription_id`),
  ADD KEY `fk_clientsubscription_client` (`client_id`),
  ADD KEY `fk_clientsubscription_package` (`package_id`);

--
-- Indexes for table `dailymealdispatch`
--
ALTER TABLE `dailymealdispatch`
  ADD PRIMARY KEY (`dispatch_id`),
  ADD KEY `fk_dailymealdispatch_meal` (`meal_id`),
  ADD KEY `fk_dailymealdispatch_kitchen` (`kitchen_id`),
  ADD KEY `fk_dailymealdispatch_delivery` (`delivery_id`);

--
-- Indexes for table `delivery`
--
ALTER TABLE `delivery`
  ADD PRIMARY KEY (`delivery_id`),
  ADD KEY `fk_delivery_order` (`order_id`),
  ADD KEY `fk_delivery_deliverystaff` (`delivery_staff_id`),
  ADD KEY `fk_delivery_route` (`route_id`);

--
-- Indexes for table `deliveryroute`
--
ALTER TABLE `deliveryroute`
  ADD PRIMARY KEY (`route_id`),
  ADD KEY `fk_deliveryroute_kitchen` (`kitchen_id`),
  ADD KEY `fk_deliveryroute_staff` (`delivery_staff_id`);

--
-- Indexes for table `deliverystaff`
--
ALTER TABLE `deliverystaff`
  ADD PRIMARY KEY (`staff_id`);

--
-- Indexes for table `deliverystaffphone`
--
ALTER TABLE `deliverystaffphone`
  ADD PRIMARY KEY (`staff_id`,`phone_num`);

--
-- Indexes for table `dietaryrestriction`
--
ALTER TABLE `dietaryrestriction`
  ADD PRIMARY KEY (`restriction_name`);

--
-- Indexes for table `dietplan`
--
ALTER TABLE `dietplan`
  ADD PRIMARY KEY (`plan_id`),
  ADD KEY `fk_dietplan_client` (`client_id`),
  ADD KEY `fk_dietplan_planner` (`planner_id`),
  ADD KEY `fk_dietplan_diettype` (`diet_type_id`);

--
-- Indexes for table `dietplanmeal`
--
ALTER TABLE `dietplanmeal`
  ADD PRIMARY KEY (`plan_meal_id`),
  ADD KEY `fk_dietplanmeal_plan` (`plan_id`),
  ADD KEY `fk_dietplanmeal_meal` (`meal_id`);

--
-- Indexes for table `dietplanner`
--
ALTER TABLE `dietplanner`
  ADD PRIMARY KEY (`staff_id`);

--
-- Indexes for table `diettype`
--
ALTER TABLE `diettype`
  ADD PRIMARY KEY (`diet_type_id`),
  ADD UNIQUE KEY `diet_type_name` (`diet_type_name`);

--
-- Indexes for table `disease`
--
ALTER TABLE `disease`
  ADD PRIMARY KEY (`chronic_disease_name`);

--
-- Indexes for table `diseaserestriction`
--
ALTER TABLE `diseaserestriction`
  ADD PRIMARY KEY (`chronic_disease_name`,`restriction_name`),
  ADD KEY `fk_dr_restriction` (`restriction_name`);

--
-- Indexes for table `doctor`
--
ALTER TABLE `doctor`
  ADD PRIMARY KEY (`staff_id`);

--
-- Indexes for table `doctorschedule`
--
ALTER TABLE `doctorschedule`
  ADD PRIMARY KEY (`schedule_id`),
  ADD KEY `fk_doctorschedule_doctor` (`doctor_id`);

--
-- Indexes for table `healthassessment`
--
ALTER TABLE `healthassessment`
  ADD PRIMARY KEY (`assessment_id`),
  ADD KEY `fk_healthassessment_client` (`client_id`),
  ADD KEY `fk_ha_doctor` (`assessed_by_staff_id`);

--
-- Indexes for table `healthcoach`
--
ALTER TABLE `healthcoach`
  ADD PRIMARY KEY (`staff_id`);

--
-- Indexes for table `ingredient`
--
ALTER TABLE `ingredient`
  ADD PRIMARY KEY (`ingredient_id`),
  ADD UNIQUE KEY `ingredient_name` (`ingredient_name`);

--
-- Indexes for table `ingredientallergy`
--
ALTER TABLE `ingredientallergy`
  ADD PRIMARY KEY (`ingredient_id`,`allergy_name`),
  ADD KEY `fk_ingredientallergy_allergy` (`allergy_name`);

--
-- Indexes for table `ingredientsubstitute`
--
ALTER TABLE `ingredientsubstitute`
  ADD PRIMARY KEY (`substitute_id`),
  ADD KEY `fk_ingredientsubstitute_original` (`ingredient_id`),
  ADD KEY `fk_ingredientsubstitute_substitute` (`substitute_ingredient_id`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`inventory_id`),
  ADD KEY `fk_inventory_kitchen` (`kitchen_id`),
  ADD KEY `fk_inventory_ingredient` (`ingredient_id`);

--
-- Indexes for table `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`invoice_id`),
  ADD UNIQUE KEY `uq_invoice_order` (`order_id`),
  ADD KEY `fk_invoice_client` (`client_id`);

--
-- Indexes for table `invoicelineitem`
--
ALTER TABLE `invoicelineitem`
  ADD PRIMARY KEY (`line_item_id`),
  ADD KEY `fk_invoicelineitem_invoice` (`invoice_id`),
  ADD KEY `fk_invoicelineitem_subscription` (`subscription_id`);

--
-- Indexes for table `kitchen`
--
ALTER TABLE `kitchen`
  ADD PRIMARY KEY (`kitchen_id`),
  ADD KEY `fk_kitchen_branch` (`branch_id`);

--
-- Indexes for table `kitchenstaff`
--
ALTER TABLE `kitchenstaff`
  ADD PRIMARY KEY (`kitchen_staff_id`),
  ADD KEY `fk_kitchenstaff_kitchen` (`kitchen_id`),
  ADD KEY `fk_kitchenstaff_staff` (`staff_id`);

--
-- Indexes for table `labtestresult`
--
ALTER TABLE `labtestresult`
  ADD PRIMARY KEY (`lab_result_id`),
  ADD KEY `fk_labtestresult_client` (`client_id`),
  ADD KEY `fk_labtestresult_doctor` (`doctor_id`),
  ADD KEY `fk_labtestresult_record` (`record_id`);

--
-- Indexes for table `meal`
--
ALTER TABLE `meal`
  ADD PRIMARY KEY (`meal_id`);

--
-- Indexes for table `mealdiettype`
--
ALTER TABLE `mealdiettype`
  ADD PRIMARY KEY (`meal_id`,`diet_type_id`),
  ADD KEY `fk_mealdiettype_diettype` (`diet_type_id`);

--
-- Indexes for table `mealingredient`
--
ALTER TABLE `mealingredient`
  ADD PRIMARY KEY (`meal_id`,`ingredient_id`),
  ADD KEY `fk_mealingredient_ingredient` (`ingredient_id`);

--
-- Indexes for table `mealorder`
--
ALTER TABLE `mealorder`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `fk_mealorder_dietplan` (`diet_plan_id`),
  ADD KEY `fk_mealorder_client` (`client_id`),
  ADD KEY `fk_mealorder_branch` (`branch_id`);

--
-- Indexes for table `mealreview`
--
ALTER TABLE `mealreview`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `fk_mealreview_client` (`client_id`),
  ADD KEY `fk_mealreview_meal` (`meal_id`),
  ADD KEY `fk_mealreview_orderitem` (`order_item_id`);

--
-- Indexes for table `medicalrecord`
--
ALTER TABLE `medicalrecord`
  ADD PRIMARY KEY (`record_id`),
  ADD UNIQUE KEY `appointment_id` (`appointment_id`),
  ADD KEY `fk_medicalrecord_client` (`client_id`),
  ADD KEY `fk_medicalrecord_doctor` (`doctor_id`);

--
-- Indexes for table `orderitem`
--
ALTER TABLE `orderitem`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `fk_orderitem_order` (`order_id`),
  ADD KEY `fk_orderitem_meal` (`meal_id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `fk_payment_invoice` (`invoice_id`),
  ADD KEY `fk_payment_client` (`client_id`);

--
-- Indexes for table `progressrecord`
--
ALTER TABLE `progressrecord`
  ADD PRIMARY KEY (`record_id`),
  ADD KEY `fk_progressrecord_coach` (`recorded_by_coach_id`),
  ADD KEY `fk_progressrecord_client` (`client_id`);

--
-- Indexes for table `restrictioningredient`
--
ALTER TABLE `restrictioningredient`
  ADD PRIMARY KEY (`restriction_name`,`ingredient_id`),
  ADD KEY `fk_restrictioningredient_ingredient` (`ingredient_id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staff_id`),
  ADD UNIQUE KEY `uq_staff_user` (`user_id`),
  ADD KEY `fk_staff_supervisor` (`supervisor_id`);

--
-- Indexes for table `staffshift`
--
ALTER TABLE `staffshift`
  ADD PRIMARY KEY (`shift_id`),
  ADD KEY `fk_staffshift_staff` (`staff_id`);

--
-- Indexes for table `stocktransaction`
--
ALTER TABLE `stocktransaction`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `fk_stocktransaction_inventory` (`inventory_id`),
  ADD KEY `fk_stocktransaction_batch` (`batch_id`),
  ADD KEY `fk_stocktransaction_staff` (`staff_id`);

--
-- Indexes for table `subscriptionpackage`
--
ALTER TABLE `subscriptionpackage`
  ADD PRIMARY KEY (`package_id`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`supplier_id`);

--
-- Indexes for table `supplieringredient`
--
ALTER TABLE `supplieringredient`
  ADD PRIMARY KEY (`supplier_id`,`ingredient_id`),
  ADD KEY `fk_supplieringredient_ingredient` (`ingredient_id`);

--
-- Indexes for table `supplyorder`
--
ALTER TABLE `supplyorder`
  ADD PRIMARY KEY (`supply_order_id`),
  ADD KEY `fk_supplyorder_staff` (`ordered_by_staff_id`),
  ADD KEY `fk_supplyorder_supplier` (`supplier_id`),
  ADD KEY `fk_supplyorder_kitchen` (`kitchen_id`);

--
-- Indexes for table `supplyorderitem`
--
ALTER TABLE `supplyorderitem`
  ADD PRIMARY KEY (`supply_order_item_id`),
  ADD KEY `fk_supplyorderitem_order` (`supply_order_id`),
  ADD KEY `fk_supplyorderitem_ingredient` (`ingredient_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointment`
--
ALTER TABLE `appointment`
  MODIFY `appointment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `batchexpiry`
--
ALTER TABLE `batchexpiry`
  MODIFY `batch_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `branch`
--
ALTER TABLE `branch`
  MODIFY `branch_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `client`
--
ALTER TABLE `client`
  MODIFY `client_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `clientgoal`
--
ALTER TABLE `clientgoal`
  MODIFY `goal_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `clientsubscription`
--
ALTER TABLE `clientsubscription`
  MODIFY `subscription_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dailymealdispatch`
--
ALTER TABLE `dailymealdispatch`
  MODIFY `dispatch_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery`
--
ALTER TABLE `delivery`
  MODIFY `delivery_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `deliveryroute`
--
ALTER TABLE `deliveryroute`
  MODIFY `route_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dietplan`
--
ALTER TABLE `dietplan`
  MODIFY `plan_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dietplanmeal`
--
ALTER TABLE `dietplanmeal`
  MODIFY `plan_meal_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `diettype`
--
ALTER TABLE `diettype`
  MODIFY `diet_type_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doctorschedule`
--
ALTER TABLE `doctorschedule`
  MODIFY `schedule_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `healthassessment`
--
ALTER TABLE `healthassessment`
  MODIFY `assessment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ingredient`
--
ALTER TABLE `ingredient`
  MODIFY `ingredient_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ingredientsubstitute`
--
ALTER TABLE `ingredientsubstitute`
  MODIFY `substitute_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `inventory_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice`
--
ALTER TABLE `invoice`
  MODIFY `invoice_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoicelineitem`
--
ALTER TABLE `invoicelineitem`
  MODIFY `line_item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kitchen`
--
ALTER TABLE `kitchen`
  MODIFY `kitchen_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kitchenstaff`
--
ALTER TABLE `kitchenstaff`
  MODIFY `kitchen_staff_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `labtestresult`
--
ALTER TABLE `labtestresult`
  MODIFY `lab_result_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `meal`
--
ALTER TABLE `meal`
  MODIFY `meal_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mealorder`
--
ALTER TABLE `mealorder`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mealreview`
--
ALTER TABLE `mealreview`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `medicalrecord`
--
ALTER TABLE `medicalrecord`
  MODIFY `record_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orderitem`
--
ALTER TABLE `orderitem`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `progressrecord`
--
ALTER TABLE `progressrecord`
  MODIFY `record_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `staffshift`
--
ALTER TABLE `staffshift`
  MODIFY `shift_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stocktransaction`
--
ALTER TABLE `stocktransaction`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscriptionpackage`
--
ALTER TABLE `subscriptionpackage`
  MODIFY `package_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `supplier_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplyorder`
--
ALTER TABLE `supplyorder`
  MODIFY `supply_order_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplyorderitem`
--
ALTER TABLE `supplyorderitem`
  MODIFY `supply_order_item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointment`
--
ALTER TABLE `appointment`
  ADD CONSTRAINT `fk_appointment_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_appointment_schedule` FOREIGN KEY (`schedule_id`) REFERENCES `doctorschedule` (`schedule_id`),
  ADD CONSTRAINT `fk_appointment_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`);

--
-- Constraints for table `batchexpiry`
--
ALTER TABLE `batchexpiry`
  ADD CONSTRAINT `fk_batchexpiry_inventory` FOREIGN KEY (`inventory_id`) REFERENCES `inventory` (`inventory_id`),
  ADD CONSTRAINT `fk_batchexpiry_supplyorderitem` FOREIGN KEY (`supply_order_item_id`) REFERENCES `supplyorderitem` (`supply_order_item_id`);

--
-- Constraints for table `client`
--
ALTER TABLE `client`
  ADD CONSTRAINT `fk_client_healthcoach` FOREIGN KEY (`assigned_coach_id`) REFERENCES `healthcoach` (`staff_id`),
  ADD CONSTRAINT `fk_client_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `clientallergy`
--
ALTER TABLE `clientallergy`
  ADD CONSTRAINT `fk_ca_allergy` FOREIGN KEY (`allergy_name`) REFERENCES `allergy` (`allergy_name`),
  ADD CONSTRAINT `fk_ca_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);

--
-- Constraints for table `clientdisease`
--
ALTER TABLE `clientdisease`
  ADD CONSTRAINT `fk_cd_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_cd_disease` FOREIGN KEY (`chronic_disease_name`) REFERENCES `disease` (`chronic_disease_name`);

--
-- Constraints for table `clientgoal`
--
ALTER TABLE `clientgoal`
  ADD CONSTRAINT `fk_clientgoal_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_clientgoal_coach` FOREIGN KEY (`coach_id`) REFERENCES `healthcoach` (`staff_id`);

--
-- Constraints for table `clientrestriction`
--
ALTER TABLE `clientrestriction`
  ADD CONSTRAINT `fk_cr_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_cr_restriction` FOREIGN KEY (`restriction_name`) REFERENCES `dietaryrestriction` (`restriction_name`);

--
-- Constraints for table `clientsubscription`
--
ALTER TABLE `clientsubscription`
  ADD CONSTRAINT `fk_clientsubscription_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_clientsubscription_package` FOREIGN KEY (`package_id`) REFERENCES `subscriptionpackage` (`package_id`);

--
-- Constraints for table `dailymealdispatch`
--
ALTER TABLE `dailymealdispatch`
  ADD CONSTRAINT `fk_dailymealdispatch_delivery` FOREIGN KEY (`delivery_id`) REFERENCES `delivery` (`delivery_id`),
  ADD CONSTRAINT `fk_dailymealdispatch_kitchen` FOREIGN KEY (`kitchen_id`) REFERENCES `kitchen` (`kitchen_id`),
  ADD CONSTRAINT `fk_dailymealdispatch_meal` FOREIGN KEY (`meal_id`) REFERENCES `meal` (`meal_id`);

--
-- Constraints for table `delivery`
--
ALTER TABLE `delivery`
  ADD CONSTRAINT `fk_delivery_deliverystaff` FOREIGN KEY (`delivery_staff_id`) REFERENCES `deliverystaff` (`staff_id`),
  ADD CONSTRAINT `fk_delivery_order` FOREIGN KEY (`order_id`) REFERENCES `mealorder` (`order_id`),
  ADD CONSTRAINT `fk_delivery_route` FOREIGN KEY (`route_id`) REFERENCES `deliveryroute` (`route_id`);

--
-- Constraints for table `deliveryroute`
--
ALTER TABLE `deliveryroute`
  ADD CONSTRAINT `fk_deliveryroute_kitchen` FOREIGN KEY (`kitchen_id`) REFERENCES `kitchen` (`kitchen_id`),
  ADD CONSTRAINT `fk_deliveryroute_staff` FOREIGN KEY (`delivery_staff_id`) REFERENCES `deliverystaff` (`staff_id`);

--
-- Constraints for table `deliverystaff`
--
ALTER TABLE `deliverystaff`
  ADD CONSTRAINT `fk_deliverystaff_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`);

--
-- Constraints for table `deliverystaffphone`
--
ALTER TABLE `deliverystaffphone`
  ADD CONSTRAINT `fk_dsp_staff` FOREIGN KEY (`staff_id`) REFERENCES `deliverystaff` (`staff_id`);

--
-- Constraints for table `dietplan`
--
ALTER TABLE `dietplan`
  ADD CONSTRAINT `fk_dietplan_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_dietplan_diettype` FOREIGN KEY (`diet_type_id`) REFERENCES `diettype` (`diet_type_id`),
  ADD CONSTRAINT `fk_dietplan_planner` FOREIGN KEY (`planner_id`) REFERENCES `dietplanner` (`staff_id`);

--
-- Constraints for table `dietplanmeal`
--
ALTER TABLE `dietplanmeal`
  ADD CONSTRAINT `fk_dietplanmeal_meal` FOREIGN KEY (`meal_id`) REFERENCES `meal` (`meal_id`),
  ADD CONSTRAINT `fk_dietplanmeal_plan` FOREIGN KEY (`plan_id`) REFERENCES `dietplan` (`plan_id`);

--
-- Constraints for table `dietplanner`
--
ALTER TABLE `dietplanner`
  ADD CONSTRAINT `fk_dietplanner_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`);

--
-- Constraints for table `diseaserestriction`
--
ALTER TABLE `diseaserestriction`
  ADD CONSTRAINT `fk_dr_disease` FOREIGN KEY (`chronic_disease_name`) REFERENCES `disease` (`chronic_disease_name`),
  ADD CONSTRAINT `fk_dr_restriction` FOREIGN KEY (`restriction_name`) REFERENCES `dietaryrestriction` (`restriction_name`);

--
-- Constraints for table `doctor`
--
ALTER TABLE `doctor`
  ADD CONSTRAINT `fk_doctor_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`);

--
-- Constraints for table `doctorschedule`
--
ALTER TABLE `doctorschedule`
  ADD CONSTRAINT `fk_doctorschedule_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`staff_id`);

--
-- Constraints for table `healthassessment`
--
ALTER TABLE `healthassessment`
  ADD CONSTRAINT `fk_ha_doctor` FOREIGN KEY (`assessed_by_staff_id`) REFERENCES `doctor` (`staff_id`),
  ADD CONSTRAINT `fk_healthassessment_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);

--
-- Constraints for table `healthcoach`
--
ALTER TABLE `healthcoach`
  ADD CONSTRAINT `fk_healthcoach_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`);

--
-- Constraints for table `ingredientallergy`
--
ALTER TABLE `ingredientallergy`
  ADD CONSTRAINT `fk_ingredientallergy_allergy` FOREIGN KEY (`allergy_name`) REFERENCES `allergy` (`allergy_name`),
  ADD CONSTRAINT `fk_ingredientallergy_ingredient` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredient` (`ingredient_id`);

--
-- Constraints for table `ingredientsubstitute`
--
ALTER TABLE `ingredientsubstitute`
  ADD CONSTRAINT `fk_ingredientsubstitute_original` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredient` (`ingredient_id`),
  ADD CONSTRAINT `fk_ingredientsubstitute_substitute` FOREIGN KEY (`substitute_ingredient_id`) REFERENCES `ingredient` (`ingredient_id`);

--
-- Constraints for table `inventory`
--
ALTER TABLE `inventory`
  ADD CONSTRAINT `fk_inventory_ingredient` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredient` (`ingredient_id`),
  ADD CONSTRAINT `fk_inventory_kitchen` FOREIGN KEY (`kitchen_id`) REFERENCES `kitchen` (`kitchen_id`);

--
-- Constraints for table `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `fk_invoice_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_invoice_order` FOREIGN KEY (`order_id`) REFERENCES `mealorder` (`order_id`);

--
-- Constraints for table `invoicelineitem`
--
ALTER TABLE `invoicelineitem`
  ADD CONSTRAINT `fk_invoicelineitem_invoice` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`invoice_id`),
  ADD CONSTRAINT `fk_invoicelineitem_subscription` FOREIGN KEY (`subscription_id`) REFERENCES `clientsubscription` (`subscription_id`);

--
-- Constraints for table `kitchen`
--
ALTER TABLE `kitchen`
  ADD CONSTRAINT `fk_kitchen_branch` FOREIGN KEY (`branch_id`) REFERENCES `branch` (`branch_id`);

--
-- Constraints for table `kitchenstaff`
--
ALTER TABLE `kitchenstaff`
  ADD CONSTRAINT `fk_kitchenstaff_kitchen` FOREIGN KEY (`kitchen_id`) REFERENCES `kitchen` (`kitchen_id`),
  ADD CONSTRAINT `fk_kitchenstaff_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`);

--
-- Constraints for table `labtestresult`
--
ALTER TABLE `labtestresult`
  ADD CONSTRAINT `fk_labtestresult_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_labtestresult_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`staff_id`),
  ADD CONSTRAINT `fk_labtestresult_record` FOREIGN KEY (`record_id`) REFERENCES `medicalrecord` (`record_id`);

--
-- Constraints for table `mealdiettype`
--
ALTER TABLE `mealdiettype`
  ADD CONSTRAINT `fk_mdt_meal` FOREIGN KEY (`meal_id`) REFERENCES `meal` (`meal_id`),
  ADD CONSTRAINT `fk_mealdiettype_diettype` FOREIGN KEY (`diet_type_id`) REFERENCES `diettype` (`diet_type_id`);

--
-- Constraints for table `mealingredient`
--
ALTER TABLE `mealingredient`
  ADD CONSTRAINT `fk_mealingredient_ingredient` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredient` (`ingredient_id`),
  ADD CONSTRAINT `fk_mealingredient_meal` FOREIGN KEY (`meal_id`) REFERENCES `meal` (`meal_id`);

--
-- Constraints for table `mealorder`
--
ALTER TABLE `mealorder`
  ADD CONSTRAINT `fk_mealorder_branch` FOREIGN KEY (`branch_id`) REFERENCES `branch` (`branch_id`),
  ADD CONSTRAINT `fk_mealorder_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_mealorder_dietplan` FOREIGN KEY (`diet_plan_id`) REFERENCES `dietplan` (`plan_id`);

--
-- Constraints for table `mealreview`
--
ALTER TABLE `mealreview`
  ADD CONSTRAINT `fk_mealreview_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_mealreview_meal` FOREIGN KEY (`meal_id`) REFERENCES `meal` (`meal_id`),
  ADD CONSTRAINT `fk_mealreview_orderitem` FOREIGN KEY (`order_item_id`) REFERENCES `orderitem` (`order_item_id`);

--
-- Constraints for table `medicalrecord`
--
ALTER TABLE `medicalrecord`
  ADD CONSTRAINT `fk_medicalrecord_appointment` FOREIGN KEY (`appointment_id`) REFERENCES `appointment` (`appointment_id`),
  ADD CONSTRAINT `fk_medicalrecord_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_medicalrecord_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`staff_id`);

--
-- Constraints for table `orderitem`
--
ALTER TABLE `orderitem`
  ADD CONSTRAINT `fk_orderitem_meal` FOREIGN KEY (`meal_id`) REFERENCES `meal` (`meal_id`),
  ADD CONSTRAINT `fk_orderitem_order` FOREIGN KEY (`order_id`) REFERENCES `mealorder` (`order_id`);

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `fk_payment_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_payment_invoice` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`invoice_id`);

--
-- Constraints for table `progressrecord`
--
ALTER TABLE `progressrecord`
  ADD CONSTRAINT `fk_progressrecord_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  ADD CONSTRAINT `fk_progressrecord_coach` FOREIGN KEY (`recorded_by_coach_id`) REFERENCES `healthcoach` (`staff_id`);

--
-- Constraints for table `restrictioningredient`
--
ALTER TABLE `restrictioningredient`
  ADD CONSTRAINT `fk_restrictioningredient_ingredient` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredient` (`ingredient_id`),
  ADD CONSTRAINT `fk_restrictioningredient_restriction` FOREIGN KEY (`restriction_name`) REFERENCES `dietaryrestriction` (`restriction_name`);

--
-- Constraints for table `staff`
--
ALTER TABLE `staff`
  ADD CONSTRAINT `fk_staff_supervisor` FOREIGN KEY (`supervisor_id`) REFERENCES `staff` (`staff_id`),
  ADD CONSTRAINT `fk_staff_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `staffshift`
--
ALTER TABLE `staffshift`
  ADD CONSTRAINT `fk_staffshift_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`);

--
-- Constraints for table `stocktransaction`
--
ALTER TABLE `stocktransaction`
  ADD CONSTRAINT `fk_stocktransaction_batch` FOREIGN KEY (`batch_id`) REFERENCES `batchexpiry` (`batch_id`),
  ADD CONSTRAINT `fk_stocktransaction_inventory` FOREIGN KEY (`inventory_id`) REFERENCES `inventory` (`inventory_id`),
  ADD CONSTRAINT `fk_stocktransaction_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`);

--
-- Constraints for table `supplieringredient`
--
ALTER TABLE `supplieringredient`
  ADD CONSTRAINT `fk_supplieringredient_ingredient` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredient` (`ingredient_id`),
  ADD CONSTRAINT `fk_supplieringredient_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`supplier_id`);

--
-- Constraints for table `supplyorder`
--
ALTER TABLE `supplyorder`
  ADD CONSTRAINT `fk_supplyorder_kitchen` FOREIGN KEY (`kitchen_id`) REFERENCES `kitchen` (`kitchen_id`),
  ADD CONSTRAINT `fk_supplyorder_staff` FOREIGN KEY (`ordered_by_staff_id`) REFERENCES `staff` (`staff_id`),
  ADD CONSTRAINT `fk_supplyorder_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`supplier_id`);

--
-- Constraints for table `supplyorderitem`
--
ALTER TABLE `supplyorderitem`
  ADD CONSTRAINT `fk_supplyorderitem_ingredient` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredient` (`ingredient_id`),
  ADD CONSTRAINT `fk_supplyorderitem_order` FOREIGN KEY (`supply_order_id`) REFERENCES `supplyorder` (`supply_order_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
