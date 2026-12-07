Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638682;
	b=N9CouWt+lwEWl1bJ0yYGTbKgihK1iUiES5u+IMYLKRXOz8yMfkerAU+N1mxl7qBosj4a
	 tEInqd/W09qjZ8MClaQRrGqD8A2zRk09tz1K83f8CJpIzPJveyMGPLZCvn5ospgy2PjDK
	 OXT6Oe0U8rp7uXBkpNjKNuFyusn07XEhsL8uxQCB4hntjj06LgHGjyZAlvc6PKJIgvkuj
	 VDzZsNvNhQ27NHhN8K+kThkpatr5oYcY4NJov1NugIhkmFA+T7Jae7zlTY98lj72pXkKt
	 fFlINn8SYH+9KPjSHiiI2OY4eMrhJKqB9UNHKGj1WfTkEimE7i6wtzzKqK9hNbU8SyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638682;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=P9Ju/z/SOAtBA4YgDAjsqsJNHMnqU3ysdlSDEHhU8fc=;
	b=TNWkFH8C/YWZbZPcKvGI5WfA52znTMNJtYxS5j/I+H9HaQ0qC/E8TFNIYo82F9ecxnEx
	 mNuVT71dZ4gMLg87zqekJReCP7N/6Z78Cag5UEVhn0SJ8yBkbKWhP0l3Xt7mRBacPN0NJ
	 irLqSGy112Vtitb7uSrys/iyhGEAtTvZtS54uA6VGBLDiggaSoGAzmo39Z9YB97JDwEpd
	 aH3SsaTRuhWNtcnzJ+EBr/odtLpvm85F+RZxsYOwp2NH5GdzjPisZgMm3XkFd0AEfIOzz
	 ZG8iDQU1I46wbXJXFrwj4bA//S7UYiF+zbt4pTBjsUENmJ+Hmrpb36YJ23V/w4pAqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ompkmWbz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFED606A31D;
	Mon,  7 Dec 2026 10:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ompkmWbz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753541F00936;
	Mon,  7 Dec 2026 10:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638682;
	bh=P9Ju/z/SOAtBA4YgDAjsqsJNHMnqU3ysdlSDEHhU8fc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ompkmWbzHfqX5vF9d32nOO0BanXYOv3N+dZTfEbv0GvqnxA0XUQDaTJEKdOMrfjDx
	 q/XEMYOMIbeFsVGzBcJYPYIfLSZGOJlghW7viOJ4YeSu89SsqoJKI5N6rYuatkjteN
	 jrdv1dTLn9J/LUn+WEVzK8NnTD3N4bsy/Pfamd7qbu2iTTRIReGYYpJRv/dcgCSIaP
	 HlOFIquiLxQ4bbfoI5X+9uKUhcEqVkIGmpDds0ZRsKWwQ8cs4FH8GLkV5V8FevFqEx
	 MTYID/zXuRCNb5X1SrzQ6KAoOybXauFXuZIb/HHUb2wYZ3s/H4eQWadl4TVn/NrIlm
	 62huvKRJhR06Q==
Message-ID: <24d01131-a16b-496d-99f9-69e05704ef72@kernel.org>
Date: Mon, 7 Dec 2026 11:17:59 +0100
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
Subject: Re: [PATCH net v2] mptcp: pm: keep port-specific endpoints from
 becoming ID 0
Content-Language: fr
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: mptcp@lists.linux.dev, sashiko-reviews@lists.linux.dev
References: <179654229702.483753.14916978481562491065@skku.edu>
 <sashiko-outbox-253531@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 xsFNBFXj+ekBEADxVr99p2guPcqHFeI/JcFxls6KibzyZD5TQTyfuYlzEp7C7A9swoK5iCvf
 YBNdx5Xl74NLSgx6y/1NiMQGuKeu+2BmtnkiGxBNanfXcnl4L4Lzz+iXBvvbtCbynnnqDDqU
 c7SPFMpMesgpcu1xFt0F6bcxE+0ojRtSCZ5HDElKlHJNYtD1uwY4UYVGWUGCF/+cY1YLmtfb
 WdNb/SFo+Mp0HItfBC12qtDIXYvbfNUGVnA5jXeWMEyYhSNktLnpDL2gBUCsdbkov5VjiOX7
 CRTkX0UgNWRjyFZwThaZADEvAOo12M5uSBk7h07yJ97gqvBtcx45IsJwfUJE4hy8qZqsA62A
 nTRflBvp647IXAiCcwWsEgE5AXKwA3aL6dcpVR17JXJ6nwHHnslVi8WesiqzUI9sbO/hXeXw
 TDSB+YhErbNOxvHqCzZEnGAAFf6ges26fRVyuU119AzO40sjdLV0l6LE7GshddyazWZf0iac
 nEhX9NKxGnuhMu5SXmo2poIQttJuYAvTVUNwQVEx/0yY5xmiuyqvXa+XT7NKJkOZSiAPlNt6
 VffjgOP62S7M9wDShUghN3F7CPOrrRsOHWO/l6I/qJdUMW+MHSFYPfYiFXoLUZyPvNVCYSgs
 3oQaFhHapq1f345XBtfG3fOYp1K2wTXd4ThFraTLl8PHxCn4ywARAQABzSRNYXR0aGlldSBC
 YWVydHMgPG1hdHR0YmVAa2VybmVsLm9yZz7CwZEEEwEIADsCGwMFCwkIBwIGFQoJCAsCBBYC
 AwECHgECF4AWIQToy4X3aHcFem4n93r2t4JPQmmgcwUCZUDpDAIZAQAKCRD2t4JPQmmgcz33
 EACjROM3nj9FGclR5AlyPUbAq/txEX7E0EFQCDtdLPrjBcLAoaYJIQUV8IDCcPjZMJy2ADp7
 /zSwYba2rE2C9vRgjXZJNt21mySvKnnkPbNQGkNRl3TZAinO1Ddq3fp2c/GmYaW1NWFSfOmw
 MvB5CJaN0UK5l0/drnaA6Hxsu62V5UnpvxWgexqDuo0wfpEeP1PEqMNzyiVPvJ8bJxgM8qoC
 cpXLp1Rq/jq7pbUycY8GeYw2j+FVZJHlhL0w0Zm9CFHThHxRAm1tsIPc+oTorx7haXP+nN0J
 iqBXVAxLK2KxrHtMygim50xk2QpUotWYfZpRRv8dMygEPIB3f1Vi5JMwP4M47NZNdpqVkHrm
 jvcNuLfDgf/vqUvuXs2eA2/BkIHcOuAAbsvreX1WX1rTHmx5ud3OhsWQQRVL2rt+0p1DpROI
 3Ob8F78W5rKr4HYvjX2Inpy3WahAm7FzUY184OyfPO/2zadKCqg8n01mWA9PXxs84bFEV2mP
 VzC5j6K8U3RNA6cb9bpE5bzXut6T2gxj6j+7TsgMQFhbyH/tZgpDjWvAiPZHb3sV29t8XaOF
 BwzqiI2AEkiWMySiHwCCMsIH9WUH7r7vpwROko89Tk+InpEbiphPjd7qAkyJ+tNIEWd1+MlX
 ZPtOaFLVHhLQ3PLFLkrU3+Yi3tXqpvLE3gO3LM7BTQRV4/npARAA5+u/Sx1n9anIqcgHpA7l
 5SUCP1e/qF7n5DK8LiM10gYglgY0XHOBi0S7vHppH8hrtpizx+7t5DBdPJgVtR6SilyK0/mp
 9nWHDhc9rwU3KmHYgFFsnX58eEmZxz2qsIY8juFor5r7kpcM5dRR9aB+HjlOOJJgyDxcJTwM
 1ey4L/79P72wuXRhMibN14SX6TZzf+/XIOrM6TsULVJEIv1+NdczQbs6pBTpEK/G2apME7vf
 mjTsZU26Ezn+LDMX16lHTmIJi7Hlh7eifCGGM+g/AlDV6aWKFS+sBbwy+YoS0Zc3Yz8zrdbi
 Kzn3kbKd+99//mysSVsHaekQYyVvO0KD2KPKBs1S/ImrBb6XecqxGy/y/3HWHdngGEY2v2IP
 Qox7mAPznyKyXEfG+0rrVseZSEssKmY01IsgwwbmN9ZcqUKYNhjv67WMX7tNwiVbSrGLZoqf
 Xlgw4aAdnIMQyTW8nE6hH/Iwqay4S2str4HZtWwyWLitk7N+e+vxuK5qto4AxtB7VdimvKUs
 x6kQO5F3YWcC3vCXCgPwyV8133+fIR2L81R1L1q3swaEuh95vWj6iskxeNWSTyFAVKYYVskG
 V+OTtB71P1XCnb6AJCW9cKpC25+zxQqD2Zy0dK3u2RuKErajKBa/YWzuSaKAOkneFxG3LJIv
 Hl7iqPF+JDCjB5sAEQEAAcLBXwQYAQIACQUCVeP56QIbDAAKCRD2t4JPQmmgc5VnD/9YgbCr
 HR1FbMbm7td54UrYvZV/i7m3dIQNXK2e+Cbv5PXf19ce3XluaE+wA8D+vnIW5mbAAiojt3Mb
 6p0WJS3QzbObzHNgAp3zy/L4lXwc6WW5vnpWAzqXFHP8D9PTpqvBALbXqL06smP47JqbyQxj
 Xf7D2rrPeIqbYmVY9da1KzMOVf3gReazYa89zZSdVkMojfWsbq05zwYU+SCWS3NiyF6QghbW
 voxbFwX1i/0xRwJiX9NNbRj1huVKQuS4W7rbWA87TrVQPXUAdkyd7FRYICNW+0gddysIwPoa
 KrLfx3Ba6Rpx0JznbrVOtXlihjl4KV8mtOPjYDY9u+8x412xXnlGl6AC4HLu2F3ECkamY4G6
 UxejX+E6vW6Xe4n7H+rEX5UFgPRdYkS1TA/X3nMen9bouxNsvIJv7C6adZmMHqu/2azX7S7I
 vrxxySzOw9GxjoVTuzWMKWpDGP8n71IFeOot8JuPZtJ8omz+DZel+WCNZMVdVNLPOd5frqOv
 mpz0VhFAlNTjU1Vy0CnuxX3AM51J8dpdNyG0S8rADh6C8AKCDOfUstpq28/6oTaQv7QZdge0
 JY6dglzGKnCi/zsmp2+1w559frz4+IC7j/igvJGX4KDDKUs0mlld8J2u2sBXv7CGxdzQoHaz
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <sashiko-outbox-253531@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Kyuwon,

On 07/12/2026 09:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mptcp: pm: mptcp_endp_get_local_id() lacks port zero check
>   for ID 0
> --
> 
> commit 874702fe9f14dee160548b2ad10549c4fae48965
> Author: Kyuwon Cho <kyuwon.cho@skku.edu>
> 
> mptcp: pm: keep port-specific endpoints from becoming ID 0
> 
> This commit zeroes the port during MPC endpoint lookups and restricts
> rewriting an endpoint's ID to 0 in mptcp_pm_create_subflow_or_signal_addr()
> to endpoints with port 0.
> 
>> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
>> index f7396628490e3..0c16812c4d366 100644
>> --- a/net/mptcp/pm_kernel.c
>> +++ b/net/mptcp/pm_kernel.c
> 
> [ ... ]
> 
>> @@ -368,7 +369,7 @@ static void mptcp_pm_create_subflow_or_signal_addr(struct mptcp_sock *msk)
>>  
>>  		/* Special case for ID0: set the correct ID */
>>  		endp_id = local.addr.id;
>> -		if (endp_id == msk->mpc_endpoint_id)
>> +		if (endp_id == msk->mpc_endpoint_id && local.addr.port == 0)
>>  			local.addr.id = 0;
>>  
>>  		/* If the alloc fails, we are on memory pressure, not worth
> 
> [Severity: Medium]
> Should mptcp_endp_get_local_id() also check !addr->port?
> 
> mptcp_endp_get_local_id() still returns 0 whenever msk->mpc_endpoint_id ==
> addr->id.  If msk->mpc_endpoint_id is stale (for example after a flush) and
> collides with a newly added port-bearing signal endpoint's ID, this path now
> announces that endpoint with its non-zero ID.

It feels like it is a different (pre-existing) issue, and should be
addressed by resetting msk->mpc_endpoint_id in:

  mptcp_pm_flush_addrs_and_subflows()

Do you want to address that in another patch?

> When that endpoint is later deleted, mptcp_nl_remove_subflow_and_signal_addr()
> calls mptcp_endp_get_local_id() and gets ID 0 instead, sending RM_ADDR for
> ID 0 and tearing down ID 0 subflows rather than removing the announced
> non-zero ID.
> 

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

