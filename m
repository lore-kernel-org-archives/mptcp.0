Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021106;
	b=jKPJj2L4xMwx/ofxmBlTyKcgm6Iushd/UodMyJ7omcZWyx1wGeRiAvKOcizqog0Nd76H
	 KaWAP+wq5evXTE3b5mpZMNpyF0Jq6Djns9KmTRkypWQ1QJSnDGB8ibL4jZ26lC+p5ZhZ5
	 gwlylbMYjuE0PZRjrRK+o9ifFy2qFUeLd4zV1p+TJgDSlZruMBls0UiLc/fU2uwQ7+6KE
	 gAhTf3phLN+7MHI2NCSsnOq02mv5OjMGkS5lZcDpNKis9MF9wvPPLrY7Mu5UzfFGxNIK9
	 VIrRT1txW44HWvEK2+9yxp0Yi+fAKeY5BKqpKm2LrQ4oDhkCHHDCPQCVRzVcLNEGD3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021106;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vnibmCAFJX92mQWJXZMkr5Lyke+Fxq2U/Tft6I+Me+g=;
	b=qkJI+RYUSHnlJzPQcKhzpIAykvu462zUuyK1AqFpQufCUNXoFlwz39drtPOXJO3kUyie
	 n4qr+yxA1Afe4gMGxcDabxDB3x7avqz5RNmfPkZ1KMPzgI9os/W47JCBSawB1O4rx0yoD
	 LFRqpx2Kiijps+A9NGWakBCsb9cXLk2L+qOTjzT4TDiDk0B0tRFk5rmzxRQRCPcioKzxi
	 tjSBGOJ+l5m6lknGXjbCCHa88muqOA9CphaYXh5d8lNXfvbqgKZj8Bg5X95RjO44bT4eo
	 Yh8mvDr8xZaWR/0ye+SiiBmmXDe0fdxVDaJPKjWkKJpLDburrxxKjfqwhGkgeDC0Rpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfRtvjyi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0214606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 10:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfRtvjyi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CAB21F000D9;
	Wed, 23 Dec 2026 10:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021105;
	bh=vnibmCAFJX92mQWJXZMkr5Lyke+Fxq2U/Tft6I+Me+g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PfRtvjyirfhlRF9N53JmBewSgB9r9bPy8A9vVoqvsnm4HMCGaP+Nmz7moYCMC8q3c
	 vvcopx657BezeBZQ98Ek3k5nIQDeuRIa7cRGDiAEyKHVFlcRy7ovZVHXdLISoQsJaN
	 ibeLgrLSuApqPjrh/J21GRJe/ZpGKgKHw0STahmNcmhom5Nd73Vp8VVqayD2QrNlau
	 iTesBItAH+Tv+5IqRMpLOZly2Zz1Zr7XOcBIsAruRQS33uXnFA83YpjOm1T7BtyBSp
	 /B4F+rQ4e8t6DLX3q6Ph1UDMNEgVtvCDF+tx9+vdrpRAquB6zEE4mVsMNvFLqP/F5C
	 4N6xJp6T3Udtg==
Message-ID: <027697bb-c753-4905-becf-d6df4cefdf07@kernel.org>
Date: Wed, 23 Dec 2026 11:18:23 +0100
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
Subject: Re: [PATCH mptcp-next v7 0/3] mptcp: options: MIB for invalid & drop
 suboptions
Content-Language: fr
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Geliang Tang <geliang@kernel.org>, Gang Yan <yangang@kylinos.cn>
References: <20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 21/12/2026 18:13, Matthieu Baerts (NGI0) wrote:
> Here are a few improvements linked to the parsing of the MPTCP options:
> 
> - Patch 1: Move the only non-suboptions from the 'suboptions' field.
> 
> - Patch 2: Track invalid suboptions: unexpected suboptions combinations
>   or invalid sizes.
> 
> - Patch 3: drop any previously parsed suboptions in case of invalidity.

Regarding this series and Sashiko [1] & Clashiko [2] reviews: I'm not
planning to send a new version.

[1]
https://sashiko.dev/#/patchset/20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org
[2]
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

