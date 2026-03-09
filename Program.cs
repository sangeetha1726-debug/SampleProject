using EmployeeManagementSystem.Entities;
using EmployeeManagementSystem.Services;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace EmployeeManagementSystem
{
    public class Program
    {
        public static void Main()
        {
            var employeeService = new EmployeeManagementService();

            while (true)
            {
                Console.WriteLine("\nSelect an option:");
                Console.WriteLine("1. Add Full-Time Employee");
                Console.WriteLine("2. Add Part-Time Employee");
                Console.WriteLine("3. Add Contractual Employee");
                Console.WriteLine("4. Remove Employee");
                Console.WriteLine("5. Get Employee Details");
                Console.WriteLine("6. Calculate Employee Salary");
                Console.WriteLine("7. Exit");

                string choice = Console.ReadLine();
                int employeeID = 0;
                string name = string.Empty;
                string department = string.Empty;

                switch (choice)
                {
                    case "1":
                        Console.Write("Enter Employee ID: ");
                        employeeID = int.Parse(Console.ReadLine());
                        Console.Write("Enter Name: ");
                        name = Console.ReadLine();
                        Console.Write("Enter Department: ");
                        department = Console.ReadLine();
                        Console.Write("Enter Annual Salary: ");
                        decimal annualSalary = decimal.Parse(Console.ReadLine());

                        FullTimeEmployee fullTimeEmployee = new FullTimeEmployee
                        {
                            EmployeeID = employeeID,
                            Name = name,
                            Department = department,
                            AnnualSalary = annualSalary
                        };
                        employeeService.AddEmployee(fullTimeEmployee);
                        break;
                    case "2":

                        Console.Write("Enter Employee ID: ");
                        employeeID = int.Parse(Console.ReadLine());
                        Console.Write("Enter Name: ");
                        name = Console.ReadLine();
                        Console.Write("Enter Department: ");
                        department = Console.ReadLine();
                        Console.Write("Enter Hourly Rate: ");
                        decimal hourlyRate = decimal.Parse(Console.ReadLine());
                        Console.Write("Enter Hours Worked: ");
                        int hoursWorked = int.Parse(Console.ReadLine());

                        PartTimeEmployee partTimeEmployee = new PartTimeEmployee
                        {
                            EmployeeID = employeeID,
                            Name = name,
                            Department = department,
                            HourlyRate = hourlyRate,
                            HoursWorked = hoursWorked
                        };
                        employeeService.AddEmployee(partTimeEmployee);
                        break;
                    case "3":
                        Console.Write("Enter Employee ID: ");
                        employeeID = int.Parse(Console.ReadLine());
                        Console.Write("Enter Name: ");
                        name = Console.ReadLine();
                        Console.Write("Enter Department: ");
                        department = Console.ReadLine();
                        Console.Write("Enter Contract Amount: ");
                        decimal contractAmount = decimal.Parse(Console.ReadLine());
                        Console.Write("Enter Contract Duration (in months): ");
                        int contractDuration = int.Parse(Console.ReadLine());

                        ContractualEmployee contractualEmployee = new ContractualEmployee
                        {
                            EmployeeID = employeeID,
                            Name = name,
                            Department = department,
                            ContractAmount = contractAmount,
                            ContractDuration = contractDuration
                        };
                        employeeService.AddEmployee(contractualEmployee);
                        break;
                    case "4":
                        Console.Write("Enter Employee ID to remove: ");
                        employeeID = int.Parse(Console.ReadLine());
                        employeeService.RemoveEmployee(employeeID);
                        break;
                    case "5":
                        Console.Write("Enter Employee ID to view details: ");
                        employeeID = int.Parse(Console.ReadLine());
                        string details = employeeService.GetEmployeeDetails(employeeID);
                        Console.WriteLine(details);
                        break;
                    case "6":
                        Console.Write("Enter Employee ID to calculate salary: ");
                        employeeID = int.Parse(Console.ReadLine());
                        decimal salary = employeeService.CalculateEmployeeSalary(employeeID);
                        Console.WriteLine($"Salary: ${salary}");
                        break;
                    case "7":
                        Console.WriteLine("Exiting...");
                        break;
                    default:
                        Console.WriteLine("Invalid option, please try again.");
                        break;

                }
               
                
            }
        }
    }



}
