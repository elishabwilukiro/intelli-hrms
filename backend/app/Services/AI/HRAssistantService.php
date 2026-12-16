<?php

namespace App\Services\AI;
use Illuminate\Support\Facades\Http;

class HRAssistantService
{
    /**
     * Create a new class instance.
     */
    public function __construct()
    {
        //
    }


    public function ask(string $question): array
    {
        $response = Http::withToken(
            config('services.openai.key')
        )
        ->timeout(60)
        ->post('https://api.openai.com/v1/responses', [
            'model' => config('services.openai.model'),

            'instructions' => '
                You are an HR management assistant.

                Assist users with HR policies,
                employee administration and HR reports.

                Do not make final employment decisions.
                Do not invent employee information.
            ',

            'input' => $question,
        ]);

        $response->throw();

        return $response->json();
    }
}