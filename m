Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416082;
	b=VPnh8nYpaagFvATBi9PblwSvkHgMlWk1HJbfCbbjtZI4g4Hy5iupQFABqhROnU/H9SGB
	 3pmeRr3lI3H51qfm/4STnJCBf+p+JC5yfb3RL9109Qt5s2MLMFlnotm9Ktf0LiLqT5jpm
	 2xGgir+9G0Lgcu4POLW0d23u0hBi+HDxk0qZZ3QOT9tQrlHyS92FXlMNCRdZEQOX7C0+y
	 fMMRfS5v9zcDKpR26cYsx079PJbJ7xgtgNjjilvrAGLxr7Mh9zqnHINr5p8epi35wApH7
	 yEwkkrgqNb9Fj28rjEccFfhlxcslDoYenHJImkCZszrnWogADQW/jMmpddmhlBahPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416082;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rRDMhBmDuykC2+hOnZs/LFPTCTGaRsT5eghuDns9Jzc=;
	b=sFWmB52wJ4MHKtHMPlzMAZn5MRuVGZTE1IM0zeiAl2UwSZfSDa9e3ipVWxieWej0IAF4
	 q1cMVn9cPI38S207dwfAC1z/jrwCUMGU+zRBf1KQq+g94oaZnoezrkiviNPWHEgwcT1MT
	 ZTpeYBbDUZqWDiK2cGfz9j/MbTvPlHEm84aQiS9jB1+lSu9l/UtzChrPSOyZFaCf2FkHs
	 WiE3s+ROyPTelYwVTue6cXFFAE+Lfwr/vnHu2HkLfCFUchmbeZxgDPEI7HRFQjoEZz3sA
	 rcywycP7OUYIWM6Er25X44WRd7xmlzlWreT9Q45FwrMkgywu97D8f3Surwa/fHCnZvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxxK+27K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD22606A68F
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 10:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxxK+27K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502641F00936;
	Wed, 16 Dec 2026 10:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416082;
	bh=rRDMhBmDuykC2+hOnZs/LFPTCTGaRsT5eghuDns9Jzc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MxxK+27KaI0p93QQ/NUpIyVT3X+/5tOEGEqcVUhkI86GnMtV4MsN+4sq0FAcBrBtb
	 tBA74U81YYAzafbe29T5+Wql/8FYCDI5ZeRl8LTxF/Ke0+stvLEUgcf16kwPJ9nm9F
	 7+/Dcmxmgi1+pEsKgC9OnSmoLQYh+j/w9xvmOV/BRi+2hnWKlrDllAkwiNpvZhnkoL
	 zANLBTmDvYD6IiKtwJisD7hrml96WcMS0t0n0jiw7RzMI1dcKZ+5+UYbN9jpJtx0Fi
	 moWRuSt1Wteus7YQaG5cQ6nrt+RSZdOqvs1cWFNGk/HzWwL6MSrip5QAClI3wHUxxo
	 ZZQsWRPAzgpxA==
Message-ID: <d5e04d79-10b5-44d5-8266-0e5e3bedba1f@kernel.org>
Date: Wed, 16 Dec 2026 11:14:39 +0100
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
Subject: Re: [PATCH mptcp-net v10 0/2] mptcp: pm: in-kernel: fullmesh: re-add
 of the initial subflow endp
Content-Language: fr
To: Abdul Wasey <w453y.me@gmail.com>
Cc: mptcp@lists.linux.dev, "Mohit P. Tahiliani" <tahiliani@nitk.edu.in>,
 Gang Yan <gang.yan@linux.dev>
References: <20261127213756.4154872-1-w453y.me@gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261127213756.4154872-1-w453y.me@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Abdul,

On 27/11/2026 22:37, Abdul Wasey wrote:
> With fullmesh endpoints, removing and re-adding the endpoint used by the
> initial subflow never creates a new subflow from it: the closed initial
> subflow stays in the conn_list, and makes the PM think the remote ID 0
> is already used, or picks its reset remote address. If the initial
> subflow was the only one, no address is left for the remote ID 0 at all.

Thank you for the new version and your patience!

This series looks good to me:

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

Now in our tree:

New patches for t/upstream-net and t/upstream:
- 8fb0ca3bd116: mptcp: pm: in-kernel: fullmesh: skip closed subflows
- 309c46498380: selftests: mptcp: join: re-add the initial subflow endp
with fullmesh
- Results: d2e8807883c1..8a825008ba00 (export-net)
- Results: 11d97c055e05..8c5c7756e450 (export)

Tests are now in progress:

- export-net:
https://github.com/multipath-tcp/mptcp_net-next/commit/d4254dfeaf86f3054dccc3105499428737193708/checks
- export:
https://github.com/multipath-tcp/mptcp_net-next/commit/2db5771b809e04de91aa8219ec024092860b4ad5/checks

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

