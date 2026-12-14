Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268991;
	b=jfoR1Mii/O0Yua9Vr9tqCm7nLd/E+5e4026Bby8rZdSBrr1Ogt0LMRwDtM8LXnC/YUov
	 KP6qcxV2xGokbk9ddHjFSUULnM/Ma9Mg7qCsGaYiFCyktKLlh1DgKoDNevoOW13wYvEZT
	 nporWk5afJ/fs5IiHwPvm8JpXfurqrZzzhNq7Nprcd+uvYwWU09n0K4ClqsGSPTE0KrqM
	 ZaM36v8tEaYWLu10h2DHpwMOvQU3prRRiJhmMmzwcq4FL8BrRYPO8h5Bw3Wt8rkiW29VR
	 0pe2mG+n0FDfYIg7Fg+7fg/FF41d+NIqlyeAVE2QgSr8sR2gBs0qCQalfkGTBuLNr8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268991;
	h=Received:DKIM-Signature:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=h1SLdGxl2YaiZX4pYYt6IWc/cazUQ6dqSltxlApqMYU=;
	b=nKvloote9+Htv7Tqf+GlqcdD2PjaaByUspMYoP6vtgcrDhc0eHlop7Bv0Mtvjb3H6VN0
	 dWwPlNvNuZA9KmXupE0p4dPsluVUfxEIAkLUqivq6H7eLZM6oqcdXv2rLUeJgPIaAc+14
	 wSFGH6qg274sYw77Kc5wBZmReEf50/i5GNW0dPChQhpccF1MXj13IjKZmDpUmNNSXAghS
	 u2aZ53Nt2FbFdNL0m0iZ3LukCCNoHGXTMRvLQ1L1vgM0WJ6STozMz6f8iiRLgRH3qM/tB
	 Kn3cFdvLwTga2XNcjWTgC74M5ptNB92D9e1Az9M857q9KFT/XoE3n+UosdUfW/907CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTYeTdmY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB939606A338;
	Mon, 14 Dec 2026 17:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTYeTdmY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93BDA1F00936;
	Mon, 14 Dec 2026 17:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268991;
	bh=h1SLdGxl2YaiZX4pYYt6IWc/cazUQ6dqSltxlApqMYU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=BTYeTdmYgugzf5N1tmJU0TpJ4gyRQVbYX83QwbZ8jOk6aIYXj2Tt765XvYn7XU2+D
	 9Y5tymF1Gj9YP+MBu1d/3bXbQARLCNdwtTdV98egXTNW3qqck0CJJdOuyebCB6eaK1
	 anZ3mv3vrj8QFqDwZIBooFrp9cbtHuoYk8bYImdk0zVEitVaKqOVpm7WcpLg+o5KD3
	 mVEziYITFEx9LqLvuNPWJtljvW2rxyvJqPOKbB4f9HBXvSZNeFZXah++1iSsVQy6Jk
	 W5XT0iOxEC9S3JpwC3fnWS/NwLICTlUvtI/HYgAXgFSzF/QDUeAxX5tTlXDZb5nOzE
	 dSxpfyYL0YdOQ==
Date: Mon, 14 Dec 2026 18:23:04 +0100
From: Matthieu Baerts <matttbe@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>, netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Message-ID: <58941112-6105-4560-9fc5-f04cc582288f@kernel.org>
In-Reply-To: <179667007695.285824.12551496470670154530@skku.edu>
References: <179667007695.285824.12551496470670154530@skku.edu>
Subject: Re: [PATCH net] mptcp: pm: reset MPC endpoint ID after flush
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Correlation-ID: <58941112-6105-4560-9fc5-f04cc582288f@kernel.org>

Hi Kyuwon,

07 Dec 2026 21:47:21 Kyuwon Cho <kyuwon.cho@skku.edu>:

> The in-kernel path manager keeps mpc_endpoint_id after flushing its
> endpoints. A newly added endpoint can reuse that ID even though it is
> unrelated to the initial subflow. Deleting the new endpoint then translates
> its ID to 0 and sends RM_ADDR for ID 0.
>
> Reset mpc_endpoint_id after all addresses and subflows have been flushed,
> together with the other per-connection endpoint state.

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

@net maintainers, please apply this in net directly.

Cc: stable@vger.kernel.org

Cheers,
Matt
--
Sponsored by the NGI0 Core fund.
