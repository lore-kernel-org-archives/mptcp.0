Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717894;
	b=IpVMC9GsAr43m8+pO3M488K5mBu+1xAl33KMwExj8959WPPLL+SVaVg2pzL4z1M2yd/E
	 lrBSBWfzeoJlWJcl+GHfrfhDd14q6BjkRcOzqi1wupCEfLzZZhUra76RlA2dYv6R6J4lp
	 oFcbBbavyR7DYP8HPHpAxfyGowgw6kjglCmJ1IVTTE8cPojXIzMGD8MTcweodGJ3yrr1E
	 +p86lDWgEXzK39QOPRWDQZweKRQiGQx2BkTfkrY0yj/OyTS3SNagmnbmfD2Otn/KR3k3i
	 HCpMTxXaA97MMw6LCjDheKXZl89w314yDDXfHjlkz39MNoPKJTgejs/MyydeWjuCVkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717894;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pu78SoJ6rX1X4ejzq/v8C6ZdcoMzEDgw0u9G6VgGI0E=;
	b=4vhr5nR6SVxU0Ek9PoO1F6D00fs7g0WHP9zTsQCUmFIzNlvR0ii+m/NEcSoJFYtBHvjv
	 Kgzl71r6QJ6DoqM/A+IgEwYbQif7YeI+mkvLNAj+1rl1d2lQqBQOsmNsrk+2L6xY7Fibr
	 ymRx/1rA6Bjz4yiD/I/xhwLoLaAxw641isRTdnyMAlOuXmgzlhCK+5JZtndFbTZ/fjVcI
	 lHkTnA++2+/UnygFivIpB8oXUpKV8IcpEc14whbd3pGgsKq+zhbZqcZrTTzqU6edDslqu
	 KknmPxEeZBaCtD4qpFe2K/rLLFqramBXDHoRWmIiQlJx1Utq2qghgJjLF+nHQK0PKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIT8Syfo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EACC606A31F;
	Thu, 31 Dec 2026 11:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIT8Syfo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB9181F000DB;
	Thu, 31 Dec 2026 11:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717893;
	bh=pu78SoJ6rX1X4ejzq/v8C6ZdcoMzEDgw0u9G6VgGI0E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kIT8SyfoETn8tE348kafUgoUA3shZUKfJb1bPdVOa3/GFCzZ4c2OiVj3xbHAWjHPf
	 jf5ZTbTjXVHnsbj8M33wWLZ+sfoLCMR1bxM8Pxi7fTf8yE+rKiYkhINS1RfAAXabfR
	 fpGPKuwXRSxrDmz2NyXeLJYlXSmWUy9aGOfy6LLfxhmM1HEnq/Y1P65mkurk1cJV+i
	 jfRVDR7SsJ70V5i6Sdwk1UcPp4FbZKjL+Y6LRoAtt0wNO4NCv2WFueVeruBGj43wEd
	 u5139w1U8mMmjhli1cV8dmcO5XoPKT+akTPYTITTwJMM0Vb9a6ERn9mrclP5T7fBC/
	 V8xxXRaQgkq2A==
Message-ID: <299407da-c6c9-4716-a602-8e9f1ae70b17@kernel.org>
Date: Thu, 31 Dec 2026 12:51:27 +0100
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
Subject: Re: [PATCH v2] selftests: mptcp: diag: Wait for all listeners
Content-Language: fr
To: =?UTF-8?B?UmljYXJkbyBCLiBNYXJsacOocmUgKFNVU0Up?= <ricardo@marliere.net>
Cc: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, linux-kselftest@vger.kernel.org
References: <20261231-selftests-net-mptcp-diag_listeners-v2-1-98a3b5511f28@marliere.net>
 <8648a31e-c9fc-4cf3-b4fa-171e97eb9f04@kernel.org>
 <DNYW57GL11DZ.2P4PPVP9XUVKK@marliere.net>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <DNYW57GL11DZ.2P4PPVP9XUVKK@marliere.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 31/12/2026 12:45, Ricardo B. Marlière (SUSE) wrote:
> On Thu Dec 31, 2026 at 8:42 AM -03, Matthieu Baerts wrote:
>> Hi Ricardo,
>>
>> On 31/12/2026 10:53, Ricardo B. Marlière (SUSE) wrote:
>>> The "many listener sockets" check starts 100 mptcp_connect servers in the
>>> background and only waits for the last port to listen before counting the
>>> listening sockets. The servers are independent processes, so the earlier
>>> ones are not guaranteed to be listening when the last one is. On a loaded
>>> or low-CPU machine, ss then reports fewer than 100 sockets and both "many
>>> listener sockets" subtests fail, e.g.:
>>>
>>>   31 many listener sockets - mptcp      [FAIL] expected 100 found 88
>>>   32 many listener sockets - subflows   [FAIL] expected 100 found 98
>>>
>>> Commit f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")
>>> replaced a wait for each port with this wait for the last one, since
>>> listing all sockets once per port is slow enough on debug kernels for the
>>> listeners to reach their poll timeout.
>>>
>>> The "many msk socket present" check before it starts 100 servers the
>>> same way. A client whose server is not listening yet fails to connect
>>> and exits, so the expected number of msk sockets is never reached.
>>>
>>> Instead, in both places, count the listening TCP sockets with one ss
>>> call every 100 ms until all servers are listening, for at most 10
>>> seconds.
>>
>> Thank you for the patch, it looks good to me:
>>
>> Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> 
> Thanks! Would you prefer to use slowwait instead, as sashiko pointed out?

No, that's fine without, slowwait is currently not used in MPTCP
selftests, and what you did is similar to other helpers from this file.

>> @Net maintainers: please apply this directly in net-next (I suppose,
>> even if it would help other CIs to have it in -net to avoid flaky
>> results for a few months :) ), and ideally add:
>>
>> Fixes: f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")
> 
> I was told to not use Fixes: for selftests before.

Oh! For MPTCP, I prefer to have them. Because I care about the tests
running on older versions (we have a CI validating them), I would also
prefer to have the Cc stable, but I'm fine without it (what is usually
done in Netdev).

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

