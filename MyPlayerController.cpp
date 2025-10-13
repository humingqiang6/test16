// Copyright [Year] [Your Name]. All Rights Reserved.

#include "MyPlayerController.h"
#include "Engine/World.h" // For GetWorld()

// Example constructor logic if needed
AMyPlayerController::AMyPlayerController()
{
	// Enable ticking if needed
	PrimaryActorTick.bCanEverTick = true;
}

void AMyPlayerController::BeginPlay()
{
	Super::BeginPlay();
	
	// Enable input for this controller
	// This is often done in the character's PossessedBy function, but can be done here.
	// EnableInput(this); 
}

void AMyPlayerController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Ensure InputComponent is valid before binding
	if (!InputComponent) return;

	// Example: Bind an action named "Jump" to a function
	InputComponent->BindAction("Jump", IE_Pressed, this, &AMyPlayerController::OnJumpPressed);
	InputComponent->BindAction("Jump", IE_Released, this, &AMyPlayerController::OnJumpReleased);

	// Example: Bind an axis named "MoveForward" to a function
	InputComponent->BindAxis("MoveForward", this, &AMyPlayerController::MoveForward);
	
	// Example: Bind an axis named "Turn" to a function
	InputComponent->BindAxis("Turn", this, &AMyPlayerController::Turn);
}

void AMyPlayerController::OnJumpPressed()
{
	// Handle jump input pressed
	// Example: Tell the possessed character to jump
	if (APawn* MyPawn = GetPawn())
	{
		MyPawn->Jump();
	}
}

void AMyPlayerController::OnJumpReleased()
{
	// Handle jump input released
	// Example: Tell the possessed character to stop jumping
	if (APawn* MyPawn = GetPawn())
	{
		MyPawn->StopJumping();
	}
}

void AMyPlayerController::MoveForward(float Value)
{
	// Handle forward/backward movement input
	// Example: Add movement input in the forward direction of the controller
	if (Value != 0.0f && GetPawn())
	{
		const FRotator Rotation = GetControlRotation();
		const FVector Direction = FRotationMatrix(Rotation).GetUnitAxis(EAxis::X);
		GetPawn()->AddMovementInput(Direction, Value);
	}
}

void AMyPlayerController::Turn(float Value)
{
	// Handle turning input
	// Example: Add camera/mouse turn input to the controller
	if (Value != 0.0f)
	{
		AddYawInput(Value);
	}
}