
<?php

namespace App\Services\AI;

use Illuminate\Support\Facades\Http;
use RuntimeException;

class OpenAIService
{
    public function generateResponse(string $prompt): string
    {
        $apiKey = config('services.openai.key');
        $model = config('services.openai.model');

        if (empty($apiKey) || empty($model)) {
            throw new RuntimeException(
                'OpenAI API configuration is missing.'
            );
        }

        $response = Http::withToken($apiKey)
            ->timeout(config('services.openai.timeout', 60))
            ->post('https://api.openai.com/v1/responses', [
                'model' => $model,
                'input' => $prompt,
            ]);

        if ($response->failed()) {
            throw new RuntimeException(
                'OpenAI API request failed: ' .
                $response->json('error.message', 'Unknown error')
            );
        }

        $data = $response->json();

        foreach ($data['output'] ?? [] as $item) {
            foreach ($item['content'] ?? [] as $content) {
                if (
                    ($content['type'] ?? null) === 'output_text'
                    && isset($content['text'])
                ) {
                    return $content['text'];
                }
            }
        }

        throw new RuntimeException(
            'No text response was returned by OpenAI.'
        );
    }
}
