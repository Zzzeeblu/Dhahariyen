<?php

namespace Tests\Feature;

use Tests\TestCase;

class ExampleTest extends TestCase
{
    public function test_root_redirects_to_default_qr_meja(): void
    {
        $response = $this->get('/');

        $response->assertRedirect('/m/MEJA-01');
    }
}
