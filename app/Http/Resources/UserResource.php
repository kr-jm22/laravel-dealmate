<?php

namespace App\Http\Resources;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class UserResource extends JsonResource
{
    public const JSON_STRUCTURE = [];
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */

    public function __construct(private readonly User $user)
    {
        parent::__construct($user);
    }

    public function toArray(Request $request): array
    {
        return[
            'id' => $this->user->id,
            'email' => $this->user->email,
            'name' => $this->user->name,
        ];
    }
}
