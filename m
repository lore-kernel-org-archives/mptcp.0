Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534873;
	b=swlIy4XL/cA77vNFAIsRWTIH5VSa2Nt59SGyK3nLir+mVRLMyzKD6wMQgc6oP4TABbJm
	 DN88eWIKw3N2V4VoERiCkGnrMwGFMszEQzPMALCTuSenXz3vCMxmDulnXzs35tI4E//h6
	 ZEFhAYTE4rumj/vEW+CmB0nXiHTXRYTrrOl1yfPad8AzvWGLCfFfB19B2wPORP2lYoydq
	 23QtARXyzqo86BEf2HarJoCM4MqZL2VSoAPwWwDBBdloA0XFVsbGGPXrQFp2s6bA5QM45
	 Imx3sbXONIkRJKv/iaMjlWjhE4LtIW/tt2VHWLwQIHGejgQBQTE2++sU85XfFtUtYEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534873;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=h8rIUTVL1LJr81q45cIX6fPVq/verzcyTtUm0v9AwSU=;
	b=2kexdAhbTUrcL8EY2YdcxOcDYJX33efaKoWcXKcE7/00GXzlYoK1bHbBPMAgUBxoeys5
	 k9HlAXDfh3t0ulb7mt6bafTgQrXW5vvU1felIdmGe2AcKuHAeAXRxgfj4VtzzDMrZtLDR
	 vX/D+uvqAZAepj9H8Kw8yqkOV0Tn0hyFHgt+0OlkgYG/SRLoCTm7bf8B1FB45ShLAlfyT
	 D0fRnkGd7ZGtMK/uJ/9eQL7zZGrMvMiTA+i0RBRr7xzAEdJoCl2OZ8GOwzkAvrOkm3ave
	 hEL8BQAeZ8oqF0AgRrngnxmHgs6q0sy8vt8n0Bor618Uc918e91ijM9uc9CgHxD8gIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiuSQnW2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D74F606A332;
	Thu, 17 Dec 2026 19:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiuSQnW2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 965E21F000D9;
	Thu, 17 Dec 2026 19:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534873;
	bh=h8rIUTVL1LJr81q45cIX6fPVq/verzcyTtUm0v9AwSU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QiuSQnW2Kk3fRaq3U26Ve1fIXS7bXtjldzn1cEVcVqQSRoocVc2xvDC18mvg9N/cq
	 fSHDmog9j1tpamdqawi3VyiOnUprZAnRq1xtrLRVDoriSqNQQg8nQAlk2Q15hOyZyl
	 4zy7M/WiI3bEVll31eHtb7OQEpKP5YPm4GfI08dTa7CQ0Mftfzpr0VZbMOlk1sCSpR
	 k9jEtHiz+H9LyorOy5ixB9EIQs7k4hoysXY93hvHTi5wtWmFovFxlt+nygFTwU5pwp
	 qL8aPMZNP6jXpvBqefyHp5RHnZxQbLh4RSROLALu8vlLsev2M+yXNKhOidbltW/4xM
	 67ilpI8zMAtiQ==
Message-ID: <2b91e113-b251-4e6f-96f9-056b4f9af28c@kernel.org>
Date: Thu, 17 Dec 2026 20:14:27 +0100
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
Subject: Re: [PATCH net-next 04/13] mptcp: fastopen: keep listeners and
 connections
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-4-93da7d8d2e37@kernel.org>
 <179749012496.3147.16366683047493818101@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179749012496.3147.16366683047493818101@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 17/12/2026 07:48, netdev-bot+sashiko@kernel.org wrote:

>> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
>> index 25d58e8a0e958..a98b0a4abc6fa 100644
>> --- a/net/mptcp/protocol.c
>> +++ b/net/mptcp/protocol.c
>> @@ -1938,11 +1938,14 @@ static int mptcp_sendmsg_fastopen(struct sock *sk, struct msghdr *msg,
>>  		 */
>>  		if (ret && ret != -EINPROGRESS && ret != -ERESTARTSYS && ret != -EINTR)
>>  			*copied_syn = 0;
>> -	} else if (ret && ret != -EINPROGRESS) {
>> +	} else if (ret && ret != -EINPROGRESS && sk->sk_state != TCP_LISTEN &&
>> +		   sk->sk_socket->state != SS_CONNECTED) {
> 
> [Severity: High]
> 
> The commit message gives this reason for the skip:
> "__inet_stream_connect() returned without trying to disconnect them".
> The same is true for other socket states. With this 

(...)

> Could the retry be gated on whether a disconnect was actually tried and
> failed? __inet_stream_connect() sets SS_DISCONNECTING exactly when its
> disconnect fails:

Yes, this is what is done in "mptcp: fastopen: no disconnect on early
errors", a follow-up patch that will be sent later. The cases mentioned
here are not regressions: before this patch, the disconnect was retried
after any error. No need for a new version.

(...)

> If the socket is kept in the deferred case, does mptcp_sendmsg_fastopen()
> also need to stop clearing DEFER_CONNECT on the msk every time?

Yes, this is also done in this follow-up patch.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

