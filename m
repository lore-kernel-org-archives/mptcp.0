Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382780;
	b=iMq+D5ZzRMjlVALWDpURZ4wf86Ltrb8mA+YCNRpz1s0m8jR/wWxXdvrbWwDLE6eIkCdW
	 bXOIupfsKmjMoss9opG1P5j3/wwByXOZMs3U5g3/1m1nwhGBkCwSQrIDqShNLpuJSdjyk
	 IEisrKznJw+/yu6BXm3EhygpiRToz5sfz3ZRD6r7Ix9EO33eiYO08tIu8rauW7I6O7aws
	 EPEFuHInER/C6iqjwaLI1Plu1jHGWUf494T1LHI3zn/dzeIxxBSXKnIO07hGgWjCTWR5u
	 GEBfDttIAN8XjcQuk9JxumpiUdPnRSwTbEPNC7OLLmqGHQruArZYhZfjejtjV43G7IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382780;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nMe9hwK8/lNhUWzl6jT5RL1CAKLN3eKfeWq9vpjSM1c=;
	b=HHnYKecNGIdPuVYgUWA+KOqq1Kw/Fihx8Uaf1HLl60mE7g47M5qDJ24CODQOv8DK5i8c
	 S85KVPhCxKWrUDMELoEDik6GSqFxLsaQ4XbOCubzPqMTwKaj00botKsHskNncc9+AFl0V
	 LOX8hnki3Ywbwq8NBG/W6M+zOgCFy2jbH3N/qrlQIj5VhneGXfoo7khheDhsiwmzzNloJ
	 gVanDa6hVJnixvljZz0CB09vAzBvWP2y8AWngtQYx++w/UU1SofXne3nTZpHlQybw7FWL
	 7+lyZqYtTLbKcojHhDUMhuUoy3Gpig+j2sGgq9mPwyXz0fKjQSIPtFJzb9MEfjA579Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fAACeo4F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B63606A32C;
	Fri,  4 Dec 2026 11:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fAACeo4F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 281421F000C2;
	Fri,  4 Dec 2026 11:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382780;
	bh=nMe9hwK8/lNhUWzl6jT5RL1CAKLN3eKfeWq9vpjSM1c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fAACeo4FVzscSUqxtZg3T3nyxNdbTZdN2GbRTSX1omYxRrpb9GQis2iB4siZlUb4A
	 kZ0LC0OLACryDfs0bAQLjTZlCSH3hQ09/HspQ7jRx9pFV7LHjf7vtlPKJOI5pguvcI
	 Unu4pA/fbifuFaOh9lCH5/elLmQ/KmDSZH/p84RYT9bpf8VYB4db+z1tV6YsoORQl9
	 OvuHnUeFn70RoGE3U7OvprlXd6xpWa0puAAFsmwPpVlLMEWqGxqpZ9fopj0GOTO5r/
	 m5bo7t0teN8hRAgR1+t9X2ndoFrXgmT+4R6RWbd1j+Ft/fqY9PbZUPIHOE80B6VyFk
	 jU3F7DLLaFpxg==
Message-ID: <e9f1a43d-f00a-4a79-aa11-b8e5a2a9567e@kernel.org>
Date: Fri, 4 Dec 2026 12:12:57 +0100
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
To: Lin Lei <llleigoing@gmail.com>
Cc: gang.yan@linux.dev, Geliang Tang <geliang@kernel.org>,
 MPTCP Linux <mptcp@lists.linux.dev>, sashiko-reviews@lists.linux.dev
References: <20261204020611.3657002-1-llleigoing@gmail.com>
 <a4fd047804d037db1e66bd4c3931e7e5f73db453@linux.dev>
 <20261204104336.3774965-1-llleigoing@gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261204104336.3774965-1-llleigoing@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Lin, Gang, Geliang,

On 04/12/2026 11:43, Lin Lei wrote:
> Hi Gang,
> 
> On Fri, 04 Dec 2026 09:08:29 +0000, gang.yan@linux.dev wrote:
>> It seems to address the same issue like a recent patch from Geliang [1]. Right?
>>
>> If so, could you plase test your scenario based on Geliang's patch, share your
>> test results on that thread, and add your Tested-by tag if it works for you.
> 
> Yes, it is the same issue, sorry I missed Geliang's patch!
> 
> I tested Geliang's patch [1] with our MPTCP + BBR scenario (as well as
> the rwnd-limited bulk case Sashiko pointed out on mine) and it works
> well.

Sashiko also has a few comments about that one.

Note: I'm working on a series that improves the performances (but it is
on top of a huge pile of fixes, so we might need to be patient). To
avoid working on conflicting areas, we might need to sync. I could
eventually share my WIP work on a branch somewhere once I manage to send
the current fixes patches I have.

> Please mark my patch as Superseded.

Done.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

