# Task 1: Creating DataFrame

# Create vectors for each column
Name <- c("Aisha", "Bryan", "Chloe", "Daniel", "Emily")
Gender <- c("Female", "Male", "Female", "Male", "Female")
Age <- c(22, 23, 21, 24, 22)
Test_Score <- c(85, 78, 92, 65, 88)
Attendance <- c(90, 85, 95, 70, 88)

# Combine into a data frame
students <- data.frame(Name, Gender, Age, Test_Score, Attendance)

# View the data frame
print(students)


# Task 2: Access and Subset Data

# 1. Display the Test_Score column using both methods
# Method 1: Using bracket notation
students['Test_Score']

# Method 2: Using $ notation
students$Test_Score

# 2. Display the first 3 rows of the data frame
head(students, 3)

# 3. Display students who are older than 22
students[students$Age > 22, ]

# 4. Display female students with Test_Score greater than 80
students[students$Gender == "Female" & students$Test_Score > 80, ]


# Task 3: Add New Data

# Create a new row as a data frame
new_student <- data.frame(
  Name = "Lina",
  Gender = "Male",
  Age = 20,
  Test_Score = 95,
  Attendance = 92
)

# Add the new row to the existing students data frame using rbind()
students <- rbind(students, new_student)

# View the updated data frame
print(students)



# Task 4: Handling Missing Values (NA)

students_na <- data.frame(
  Name = c("Aisha", "Bryan", "Chloe", "Daniel", "Emily"),
  Gender = c("Female", "Male", "Female", "Male", "Female"),
  Age = c(22, NA, 21, 24, 22),
  Test_Score = c(85, 78, NA, 65, 88),
  Attendance = c(90, 85, 95, NA, 88)
)

# 1. Check for missing values (NA) in the data frame
is.na(students_na)                
colSums(is.na(students_na))     
sum(is.na(students_na))           

# 2. Replace missing values in Age with the mean age
mean_age <- mean(students_na$Age, na.rm = TRUE)  # Calculate mean (ignore NA)
students_na$Age[is.na(students_na$Age)] <- mean_age

# 3. Replace missing values in Test_Score with the median test score
median_score <- median(students_na$Test_Score, na.rm = TRUE)  # Calculate median (ignore NA)
students_na$Test_Score[is.na(students_na$Test_Score)] <- median_score

# 4. Replace missing values in Attendance with 0
students_na$Attendance[is.na(students_na$Attendance)] <- 0

# View the cleaned data frame
print(students_na)