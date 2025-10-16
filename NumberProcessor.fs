open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x) // Square each number as an example processing
    |> List.filter (fun x -> x > 10) // Keep only numbers greater than 10 after squaring
    |> List.sort // Sort the results

// Generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" randomString extension

// Main program
let main() =
    // Sample list of numbers to process
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    
    printfn "Original numbers: %A" numbers
    
    // Process the numbers
    let processedNumbers = processNumbers numbers
    
    printfn "Processed numbers: %A" processedNumbers
    
    // Generate a random filename
    let fileName = generateRandomFileName ".txt"
    
    // Convert the processed numbers to a string
    let content = 
        processedNumbers 
        |> List.map string 
        |> String.concat ", "
    
    // Write the processed numbers to the file
    File.WriteAllText(fileName, content)
    
    printfn "Processed numbers saved to file: %s" fileName

// Run the program
main()