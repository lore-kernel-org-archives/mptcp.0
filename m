Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268823;
	b=gKr1L4i7JRmCJTnGtt16prDa+twzeUsqkbT5mlcx7RjWjVPRgLSohh8jOInse1x3ysLH
	 zjHu+eA/dzhpYyUga2ya1/rVswP7ekbTUv+4yk2RHKnGVqSjvVrYKni8CEbvbTzSG0o0F
	 k03nGHOQZ8JRejTGpiUrMPZGyWD1zo5IfS28wYW5An37mS7ws0tnSMh+8NfOzKvDTRUjZ
	 OOMcT98UYwPh+svKlLHl+LWXvxV1eoZTQE7cBsgTZrt9jpa2axl9ET4sDTg9woL1ARDBn
	 guZb6SBkTuhwT4VZLIpExycyv7aDPB1QFZoK5Nll1+FzDjNA9JRCRbJbtGsd0DEGOaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268823;
	h=Received:DKIM-Signature:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=i+JnzfEeOx4JZ5b4BGBdRrat9j8JcpWuR3GJSD89JzE=;
	b=2FMBJEBUXOqxuDZv3JiAAcvbMOQbAoKI7hDaGhwq0A0BlOArd6iJkAGIKSf6TZXKqkxp
	 I1VQciTjEo5xUQm7r3qoy6j9CTTHzpTJbkA6zoWrPC60KIJO+7z3DK0H+1Ahjzgh3hKuh
	 V3/jN3CtEJ7TlQN1oL8wlcVCzzXb1ebrYv/CeQDt6s7sBz5w6nY1cPA9Jz7UvMHBXqLeS
	 JCJwLA2uXlG3GJ7ZZvZ2TGLuF0tGplPk+uez8FvncZzuYhZO8xo4IajFxPBTv2+JUvk53
	 O9fIHIi9jwBQYbl7tjJ/qRdZrSHPnI+eWGgmijqJBLMuhyAgVVQM96yyZq9mNu+3q0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fh9gmEa9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648D0606A327;
	Mon, 14 Dec 2026 17:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fh9gmEa9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4021F00936;
	Mon, 14 Dec 2026 17:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268823;
	bh=i+JnzfEeOx4JZ5b4BGBdRrat9j8JcpWuR3GJSD89JzE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Fh9gmEa9qtsLUQ3KEJcveTZwrP+QTZDsjSf7tHNEDeJtgcQV70e5Vbe65Q4Omvoje
	 6YJ86HZG8qBoETVzFok0Qebf6R9qvt/MvqTGwpxoLZ2PA6H74yc94s4y1AFY0hX6Nj
	 UGcAaBBaDeq2a2AnB+QnT9mLHVziAOlGPs9yot2sa2N1+8u82Ka5dqCcV5yV1vIPzd
	 NYHlCHHqGf/BAPwwYWsI5j/ADO5J2exMBh9bYNSmT1JQ83gwIdxd9hCsWlmJSNiGJc
	 D9RQi6cGAh88qslN0l+D+/GQBS5cJRuAeyDJJpt6rojNs7C2HR+PwMxXDsXJKl4DSU
	 Jf6wm41OkmC+Q==
Date: Mon, 14 Dec 2026 18:20:15 +0100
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
Message-ID: <eeb2ed95-88e4-4f11-b141-bb64d364232b@kernel.org>
In-Reply-To: <5446c7d5-dcd3-44e6-9c5e-afba4d7c7c8c@kernel.org>
References: <179654229702.483753.14916978481562491065@skku.edu> <5446c7d5-dcd3-44e6-9c5e-afba4d7c7c8c@kernel.org>
Subject: Re: [PATCH net v2] mptcp: pm: keep port-specific endpoints from
 becoming ID 0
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
X-Correlation-ID: <eeb2ed95-88e4-4f11-b141-bb64d364232b@kernel.org>

Hello,

07 Dec 2026 11:21:53 Matthieu Baerts <matttbe@kernel.org>:

> Hi Kyuwon,
>
> (Please don't cc CIs/Bots next time.)
>
> On 06/12/2026 09:03, Kyuwon Cho wrote:
>> The in-kernel path manager can classify the endpoint linked to the initial
>> subflow as ID 0 even when that endpoint has a nonzero port. The resulting
>> port-bearing ID 0 ADD_ADDR is stored with that port, but ID 0 removal looks
>> for the required portless form. The stale announcement then makes a later
>> announcement hit the warning in mptcp_pm_announced_alloc().
>>
>> Normalize MPC endpoint lookups to port zero, and only rewrite an endpoint's
>> ID to 0 when its port is zero. This prevents the invalid port-bearing ID 0
>> entry instead of making removal accept it.
>
> Or said differently: a port-bearing endpoint cannot become ID 0.
>
> (no need to send a v3)
>
> Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

I forgot to add: @net maintainers, please apply this in net directly.

Cc: stable@vger.kernel.org

Cheers,
Matt
--
Sponsored by the NGI0 Core fund.
