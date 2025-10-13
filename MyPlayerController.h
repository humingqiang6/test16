// Copyright [Year] [Your Name]. All Rights Reserved.

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "MyPlayerController.generated.h"

/**
 * 
 */
UCLASS()
class AMyPlayerController : public APlayerController
{
	GENERATED_BODY()

public:
	AMyPlayerController();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:
	// Called to bind functionality to input
	virtual void SetupInputComponent() override;

private:
	// Input Action Functions
	void OnJumpPressed();
	void OnJumpReleased();

	// Input Axis Functions
	void MoveForward(float Value);
	void Turn(float Value);
};