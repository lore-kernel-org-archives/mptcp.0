Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406935;
	b=Z47onm3WlMipEOMN0OwcecPGXFRS1WkzUqyslfgm9QQpcShQz6alveO42Xhq3ijAvYXT
	 /nG82XBA9nc/ALJlH7hD5VeRB4thuWmCVwDA/eDITPol5NRxE/6vFVptCrykCQqTQKxtm
	 V5UksgsCONva1O0iRVZmxyBChhqqWcwv5K+2596Fw92g9Q2OtxNHG/aMAMi1c7ENJRnYA
	 7vi35zEh/gmqzHX2e0Ov8lVCmnCYTA8fEIHyjNkFlsUO8AKTiUAJUPoBPkWmed5U77OAs
	 XUf6hDlM6nXrAvkemoUdMOfYbh1De44FjzYFYtNqEVB+I+VsaJwdKJTLzEnO1WGAeZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406935;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:From:To:Cc:References:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=13jcHHx6fi+PAFcs+hbODcu8Ex7xVYXvI1HEP+8xryk=;
	b=uUy9QpGO9mxrZ5AaK3ZbWE55nNXFLs9n0ZdoAsXhNEkrd5uFh6fgAnmnqTmO8vUJ1hIj
	 o90l3VaPRNQaH3yDnIyjGhXdNtzLgGGkEvyh3ewxM9/9uRpKF+JUXazUN6yit6HDSRhnE
	 dx9wTvMbRSC7Cjq8GVj8twUolRfzRaeG/lF8BnFVJMOCr4W+DjgHHoychAvpD2rZ/pmLa
	 qjnwVAzsZhW8j5L1pnmWeStYHwbn0Nil2E+g3FH54sXMLcdW3iuK445mZX2qoE7qW2Sqh
	 XOWVjYesIjiToMl04Ej8m/lm00z+75HMb2OtML2xuXmL2yNoxN+zBW5cwhBKg4W8siQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfzqiHD1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55947606A32C;
	Fri,  4 Dec 2026 17:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfzqiHD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540911F00A06;
	Fri,  4 Dec 2026 17:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796406934;
	bh=13jcHHx6fi+PAFcs+hbODcu8Ex7xVYXvI1HEP+8xryk=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=cfzqiHD1xFaCLXs/eFEOldlfesZlPY4Vpak8i+VPuUmNkZVdTeq1QXuxxbVSieJ+1
	 qSqK0CUtfON0gXhgK1WC2gI4VJKn7YJtDzkObpER5tZwBzmDCgkxFGbucHMMX/yX0d
	 9JDnl5jDXjCpDxDX3PjL3v4arclbi7lkKDjnRleeasOwZbP3i56Wu/IAyqX+mqZE/a
	 piypqDrfvl0sLDn9GHRaBQqNzUOI20iDPMcXZLZJKjl+dataiqMcV2gfkRc13ebahJ
	 a/5rhWK6vIqFMASt4R8kMgttPfiWb0jJPkNFeNWojRqNtlspD29F4Kh6aV5tiKai9Z
	 rVsiMGIhQrp2w==
Message-ID: <39ac2d63-215f-4fcf-a62f-6af73e4f0543@kernel.org>
Date: Fri, 4 Dec 2026 18:55:30 +0100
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
Subject: Re: [PATCH mptcp-net] mptcp: check app-limited status on subflow
 sends
Content-Language: fr
From: Matthieu Baerts <matttbe@kernel.org>
To: Lin Lei <llleigoing@gmail.com>
Cc: gang.yan@linux.dev, Geliang Tang <geliang@kernel.org>,
 MPTCP Linux <mptcp@lists.linux.dev>, sashiko-reviews@lists.linux.dev
References: <20261204020611.3657002-1-llleigoing@gmail.com>
 <a4fd047804d037db1e66bd4c3931e7e5f73db453@linux.dev>
 <20261204104336.3774965-1-llleigoing@gmail.com>
 <e9f1a43d-f00a-4a79-aa11-b8e5a2a9567e@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <e9f1a43d-f00a-4a79-aa11-b8e5a2a9567e@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Lin, Gang, Geliang,

On 04/12/2026 12:12, Matthieu Baerts wrote:
> Hi Lin, Gang, Geliang,
> 
> On 04/12/2026 11:43, Lin Lei wrote:
>> Hi Gang,
>>
>> On Fri, 04 Dec 2026 09:08:29 +0000, gang.yan@linux.dev wrote:
>>> It seems to address the same issue like a recent patch from Geliang [1]. Right?
>>>
>>> If so, could you plase test your scenario based on Geliang's patch, share your
>>> test results on that thread, and add your Tested-by tag if it works for you.
>>
>> Yes, it is the same issue, sorry I missed Geliang's patch!
>>
>> I tested Geliang's patch [1] with our MPTCP + BBR scenario (as well as
>> the rwnd-limited bulk case Sashiko pointed out on mine) and it works
>> well.
> 
> Sashiko also has a few comments about that one.

I will try to address them in a new version in my huge fixes' series.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

