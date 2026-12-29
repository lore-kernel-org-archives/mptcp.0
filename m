Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567712;
	b=XKiAY9uLfHzUIVKgE/q23fJ9zgVdNKA5V8bP+7JK7ua7mapAWZ7Sm2hRskqp0X5UxlJl
	 IKDAEI6YEmAbJYk1eS2u5EnHfVhYQ7a4W44/eABInL9SFnCQH9oCEC5CwNYJDodHT0KQo
	 92DP1oIC4qUOoRuJur/NMkBh2D81AcrmCeQAEiSKmH+mH63fPSo7+E1CYnh9iJRj7i29X
	 cLXM/iPaswC0yqqg45Mn8s3WuNVJYhGzH8Jw+TkajElDsWSNHXJfVkGLiB0hWhnEmBYLA
	 1aqYExsOJyp/QBC7uc/8kQMeFFOs1e0TrpPO56vOdzsmOGgiwaBNcrupxErUM7rh4IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567712;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EFCmB+grShNGP+J5fY8B6NTS091DRYkpHyLi/HCBjFU=;
	b=NxUlAk4lOkQwBjnFy1RpyJr8AMa8W0i2Rt71e/rzI+txlAIMlPKxGoWuIjtU6PXHwxcl
	 peZf5xl3vmBh3WWyfHko/AmE15VzxO/KCtOg5tiX5j4kKBg/XPBJwGvoF0uRXlqgjAjIs
	 pMxGqHkRHwsuFXpGzao9/W4hjz7a6WK4VReWgFsKkiyTYmhkHD7GBdPBxmk20Ax6L7Lo7
	 ONRiaqEuU5n4uXs+Vh/DSKALJC957npnjb/yRcCZiw7EIrH10CVGPbLTyAEm5Tc5yOdBf
	 CSYiGIDFFWgQqjrJUFKH6BXl6qFnJUy4o9zJ++/RIWI2BHvR5lzNZsbqtdBn0MxG97g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZeWvWmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC4C606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 18:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZeWvWmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43C961F000D9;
	Tue, 29 Dec 2026 18:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567712;
	bh=EFCmB+grShNGP+J5fY8B6NTS091DRYkpHyLi/HCBjFU=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=mZeWvWmRGpeH7zvXLxOocaNz7zv5DY1PgJ7eaI5HOqqpgK/TkrpXwZh0Aes0Nhh1B
	 r+SbWZewaS54fPri9f4OqbOfAaYSj7txHqVMSTlTL9hz07OdRNMsvdZcMe6gVKB/n8
	 A2rrOSpVbUM+ZmuW03Lo8SWdJtZ3PnYL2odBT1f9xt5jYm3YUStdlCdZAT7ei6X5GF
	 HWtP3jP2P6vhku1Rv8Whvp0LGRI1tfySmtMfVfFP5X5g1uWunBLH72IdaCsgKbm0IJ
	 NQDiRfYgQCpvWi+3IQoRbA6yXvhtmRmJVzzmtMnVxezNgUA/CUsnLG6tjQFUcCnIaK
	 msWPxByTXMARA==
Message-ID: <0c0ec97d-6f04-4319-92cb-17bc384e4a35@kernel.org>
Date: Tue, 29 Dec 2026 19:08:30 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH mptcp-next 0/2] mptcp: sched: atomically update scheduler
 sysctl
Content-Language: fr
To: Gang Yan <gang.yan@linux.dev>
References: <20261223075540.102789-1-gang.yan@linux.dev>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261223075540.102789-1-gang.yan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Gang,

On 23/12/2026 08:55, Gang Yan wrote:
> This series is a follow-up to the scheduler part of the following
> series:
> 
> https://lore.kernel.org/mptcp/cover.1790147728.git.yangang@kylinos.cn/
> 
> The original series covered both scheduler and path manager changes.
> The path manager changes still need further work, so this series
> separates the scheduler changes and submits them first.
> 
> The scheduler sysctl currently stores the scheduler name in a per-netns
> character buffer. Concurrent readers can observe a partially updated
> name. Store a pointer to the immutable struct mptcp_sched_ops instead,
> and keep the selected provider referenced for the lifetime of the
> namespace.

Thank you for this follow-up! The code of the two patches looks good to
me. Can you please send a v2 with a few changes, mainly in the commit
messages, mainly to avoid being flagged by AI bots when sending the
patches to netdev?

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

