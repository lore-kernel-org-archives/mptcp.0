Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418227;
	b=KhGEEoRDugKAAeGmbDqvQ4lfovX5Ub+BWsNh79yivxQUR480EO5EU/gIRr895M+7jojD
	 C58wpYc3QWgEkkt5Bp3RN181ldSUgCfYh7U92Yrn1htf514fnFI6p9Ta6INgJF9C72b2W
	 v35BNaWB1czfqh/zVGYkTjyRc3t99UPqRmX21F18wjd5lUo4JCMMRdYhe0JMlM06FItmP
	 yFZTutWS4thqPHJX77GLjoeLIyQ7HMuOlWkRWu2+dFNDLsxeElmQR/IOfZiFyMog/oHrS
	 piETJF+l/lFoZrDuBrpy3m7jVOtF8O2sv3P3Yivn4Q73eNcZclv6ZK5wKKCKDfDhpwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418227;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=b6YttK4aVbGEKH3P6e+kBpOz9IcGq4oaujtGZLKZXoM=;
	b=HhTGLd9aTLD4bdaof3cYym2CV65qxN+Pt7z3ubNSYOpd2aqzhE7pY6q2FYyLcUrV7rKH
	 Pzyy/Ka811fbXmhFdUSq9/jjepNeMfGdKIy/KEHk4URAo1u9Jiyf0JmAhgFYeSzx8AMMx
	 lMijZDTbTJewZNjcal2HhbShk+ZD2GG3XMFzRPqGh0lMu3bLJKzbmBpJCDFBff0BSxLIs
	 +105PLFG7MhDBfqtSaEAXUlhOoIa8MfqXKw5caY40qhI4GmrahK1X50dWTqoQfEoKKjBy
	 wuZy7gCh2/EBszZEuqItzTRBR1rA13cXtc/JYLU6PNiv4rtDBWigQnpyocE/dUjXa7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPeV21S5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264BC606A320;
	Wed, 16 Dec 2026 10:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPeV21S5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2132F1F00936;
	Wed, 16 Dec 2026 10:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418226;
	bh=b6YttK4aVbGEKH3P6e+kBpOz9IcGq4oaujtGZLKZXoM=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=mPeV21S57OyWf4kjd+MNnOoakY9ZDR6K3XH8nwLvx/WmLpOki91VX7rwG2isWWca4
	 +sX33VleavViA3L6zCvW8BPDHIqWyqOJAGDyDnMKZw/91w+/hTpfK24Z7e0Ufv5SJw
	 yVUIgjuulpF26Wz6D5taLkKeHE6R3R5aVpchEk+v33odzSAkf/+zENNNul6YlGLvT8
	 EiAb3OnNzhGlE2p6vhKdY9c+W1WihFSqPt2yhfRbklv+GoW66BnTo/XdHXqdSF/hww
	 J+RSHt56L9IgMKNsYik23dEVz7HDXH9tM30TuU9VXvviC0U2B0pRVvLFVJPFAyeh7y
	 0nAyefvRQvHeA==
Message-ID: <ecd411a4-6822-4dcf-92f4-59aac3698577@kernel.org>
Date: Wed, 16 Dec 2026 11:50:24 +0100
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
Subject: Re: [PATCH mptcp-next v3 2/5] mptcp: reject MP_JOIN earlier
Content-Language: fr
To: sashiko-reviews@lists.linux.dev
References: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
 <20261215-mptcp-reset-mpj-early-v3-2-51bcb67cec7f@kernel.org>
 <sashiko-outbox-271223@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: MPTCP Linux <mptcp@lists.linux.dev>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <sashiko-outbox-271223@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15/12/2026 19:21, sashiko-bot@kernel.org wrote:
>> @@ -1613,6 +1615,22 @@ chk_join_nr()
>>  	fi
>>  
>>  	with_cookie=$(ip netns exec $ns2 sysctl -n net.ipv4.tcp_syncookies)
>> +
>> +	# The early reject is racy: if missed, the join is rejected after the
>> +	# SYN+ACK, as on old kernels without this counter, except with cookies.
>> +	if [ "${disallowed}" -gt 0 ]; then
>> +		count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")
>> +		if [ -z "${count}" ]; then
>> +			syn_rej=$((syn_rej + disallowed))
>> +			[ "${with_cookie}" = 2 ] ||
>> +				syn_ack_nr=$((syn_ack_nr + disallowed))
>> +		elif [ "${count}" -lt "${disallowed}" ]; then
>> +			syn_rej=$((syn_rej + disallowed - count))
>> +			syn_ack_nr=$((syn_ack_nr + disallowed - count))
>> +			disallowed=${count}
>> +		fi
>> +	fi
> 
> [Severity: Medium]
> Can this elif branch mask a broken early MP_JOIN rejection path across
> all join_disallowed tests?
> 
> When ack_nr is 0 (for example, "single subflow, limited by server" in
> subflows_tests(), where pm->accept_subflow is initialized to false), no
> other subflow is completing a handshake in parallel, so early rejection
> cannot race.
> 
> If subflow_token_join_request() ever regresses to post-SYN+ACK rejection
> while MPTcpExtMPJoinDisallowed still exists and reports 0, count <
> disallowed rewrites the expected counters to match late rejection and
> every join_disallowed test silently passes.
> 
> Gating the elif branch on [ "${ack_nr}" -gt 0 ] would keep the race
> tolerance for multi-subflow tests while requiring early rejection when
> ack_nr is 0.

Yes, I can do that in a v4.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

