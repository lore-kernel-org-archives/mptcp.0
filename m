Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954203;
	b=HHb7mJHwaqBuQxlSaN/B6TAnJYl5Zs34hTa60WKbjT7L12G9VQUV3tjFNuJRUmtMQXcE
	 UW3CJ3LxLmGj8u36u61c0XPyc8IBU75IgkHRVxvZxwUuDUFEE9ioti9Yrz5rXfHaSa2nP
	 mXGoumkjEdsOWO79+YLpN3XHFomcdDeR5cBMMPldmS0qIjWHLEZY7g+DNhZOK3+m7Z4Wl
	 aG0MFawv4JOhS+kda65LOlYx1/u0hIvMcGFLhsrzx3tmahCG05Z7xcGn4j3YtvqufLGtY
	 P1x4FDyapcntot2gDLhw9zrPtVKXju+4/1WBnynlQyGdSyp72QNb0S0nxw2B99nxp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954203;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:From:To:Cc:References:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MQimzlshVipFZdsvo/hwdP27IAFv6tTeuyCkJBLYXS0=;
	b=Sa6JANf0Z/RZMTS++5P5V/6i8XGZ4B2CEYZwdf9Kw+dk7zZTv7xTi9kIbhm+EkNYxKz/
	 XPNqDYT4Zrv2cqI1BCpTV+jI4xfYaC6TqVKv8iLMW9g8oPEbI1FAeV1U35G0NJFiZbF37
	 G2KEzn5qfinj8yFMWZr0IwrmgCDxR7/NRG7RD0YgaR4ubMF6k6Lhbuzos6qm/vMLzw+Xw
	 x0MU/HyoEU1rOcWFloVoYqZNbIGLwK5O6QG/Py2fAKP99cdKfGoHUHrb3LQ2WoGfl69tt
	 c9uKzlH0K84pn0jq4yH8ACo0ZTLgML7EL3o6/0rJ8e+ney9rnokFoiAT7qF/U8KcNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtWVgRpz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9267F606A31A;
	Tue, 22 Dec 2026 15:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtWVgRpz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289811F000D9;
	Tue, 22 Dec 2026 15:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797954203;
	bh=MQimzlshVipFZdsvo/hwdP27IAFv6tTeuyCkJBLYXS0=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=EtWVgRpzeyHnok/kf+Y3DKd4sszC+Rg0hdLr5BSFjJNUdmMofUcQLaesoI2arzz3e
	 +dl28EQc7o2hLZPl5Ta5trsDKHMG/9MH7ii9AbPmYk8O5y7SV1+bukcxcdC4VaG+zR
	 ITUyj1AQ+ytXGDCJBadQF78moYv/PwIGGXon+AtSiCVgEWBKldkDWs1c2B3PzK4xu8
	 UdUpUiBmxeQ9GWq8zIkqcST60GC+FeZUm4cLzum1vs1jZ/MSxZT7sBGMkWh7G9pIoQ
	 fbb7Sgnx+INyih51A0fpCSbj53wAMCk3OECYG3G/sbQVuvr2f7S2CRSWXaN3AZImJ7
	 6xjd4wWMWSDhg==
Message-ID: <6c822e96-8878-4918-bc58-293f805022b4@kernel.org>
Date: Tue, 22 Dec 2026 16:43:20 +0100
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
Subject: Re: [PATCH net v2] mptcp: use refcount_inc_not_zero_acquire() in
 token lookups
Content-Language: fr
From: Matthieu Baerts <matttbe@kernel.org>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 mptcp@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179782946960.3834726.12831301698194498475@otcaix.iscas.ac.cn>
 <179790806013.1290947.14951420235894334852@otcaix.iscas.ac.cn>
 <eacd0723-6b46-46e6-9395-f3165ee13bb3@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <eacd0723-6b46-46e6-9395-f3165ee13bb3@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 22/12/2026 16:40, Matthieu Baerts wrote:
> On 22/12/2026 03:54, Yang Wang wrote:
>> mptcp_token_get_sock() and mptcp_token_iter_next() call
>> refcount_inc_not_zero() and immediately inspect socket fields such as
>> msk->token and sock_net(sk). Using refcount_inc_not_zero_acquire()
>> expresses the required acquire ordering before reading those fields.
> 
> Thank you for this fix, it looks good to me:
> 
> Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> 
> 
> @net maintainers: this can be directly applied in net (or net-next, it
> doesn't look urgent to me).
> 
> 
> @Yang: note that this fix has already been shared before, see:
> 
> https://lore.kernel.org/tencent_BB8DA72524E32FD374B8B2950B247B62E207@qq.com
> 
> So it would have been good to add at least:
> 
> Reported-by: Hang Nan <2122295973@qq.com>
> 
> (Maybe the net maintainers can add it?)
> 
> 
> While at it, next time:
> 
> - Wait at least 24h before submissions, and ideally wait for Netdev
>   Sashiko review before sending a new version.
> 
> - Cc all the maintainers, see ./scripts/get_maintainer.pl or use 'b4'
>   with "b4 prep --auto-to-cc".

 - And create a new email thread when sending a new version. IOW, read
   those:

     https://docs.kernel.org/process/maintainer-netdev.html

     https://docs.kernel.org/process/submitting-patches.html

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

