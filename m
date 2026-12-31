Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712145;
	b=x44kYTh9OW08uQvCvGwUlTmdtW6p7m/qwYhzq4LqGTuHBV1X8OGlXgzzq0YyejVXfWzP
	 ZUie7MVDehodMNLCo2fH97jqtjtQEn30lS+7Vz/Bk28SiXcpMYOmh95FTGNstx4T5SKHl
	 AfWzOYD9yOHfUN+awrqS1BFmm7k/k28fZRuHIZ/e00GEUh75XEjoo1qKVoxOIQc68eAnX
	 yHdn1CMwYMN4aFyS0ZOVoD/v1U3aXv2CBGVb+xPBH5g1ztVh5ADSlcVCdxk7lqF5bbZ64
	 mVBP+EZ+G88je/XbS/8z1JJg5VwJy9qT/Xw02Vm78kuftwzfTYpV5czV3KXUo/r0EmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712145;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LK6t8zoibiLC+hZ5OCV27bsAZ07dbgneW+TQ9Hu17nY=;
	b=ZFMWT+LLH0TOei1QM/An8Oz2WIwEJJmGZP6S6Kt9Ef0zccUvlGjpXZsgRyseRnRbTGEN
	 i98VVTvFaGE6AIVuUf3OCTpUdACkR2bXvh85F8yVRtyAqbsrOAZUHh1JYbV5guZP3rsnY
	 o4ZCW9TvTAQ0ynA8R8q9csMNRv0bZ3amNoGZTpwRgM+3xQ3EE1RgdM/c++OGzRXVFY9Yy
	 JueLek0yz1R/T7IKY1j4Q0v4tSvtROhoh20/q/YhNc6DNYrfuGdcfvtkUb+kduKdqPj5k
	 UGCMeUB7ldEdVMTTQYxEUf6xwZjiC+1mDscTuSFD4cmDbWX3RDhS8KM2xh9mDgooCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjKCWtyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D843606A31F;
	Thu, 31 Dec 2026 10:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjKCWtyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E7991F000DA;
	Thu, 31 Dec 2026 10:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712144;
	bh=LK6t8zoibiLC+hZ5OCV27bsAZ07dbgneW+TQ9Hu17nY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OjKCWtyEZptmyHWlM05h0pRwPJT0IqFgYm9J5y+CFxq3kaBGXnEHXk55AqsdTY+R1
	 GYyneEoQZVJ45tAbIslpQpFV54LBAnXXjhf4WMSl7Qm4D7t+TOPUySqked4ipk5b0v
	 uDqO+U2HXHHRl4Vkf2QrATpNvmaXJad3cFRtqmy55BZJ73LqNp5wQFE5TzK58nIk8w
	 eH6dX+/qIp2JykN7FqhMM4bghCpJeVpxZhk0vxDQeZuwecDjRmEDCQ4E6aelZMYTu7
	 FYj0oeUgwygQc9p1UfOg5HksHQcvaPLShPch2d5pduGE1ZsJx2AMy+q9ZUgx6N/Wmv
	 ghzoZQ9waTlnQ==
Message-ID: <50404afb-acea-44e7-a8ee-4b50491e4193@kernel.org>
Date: Thu, 31 Dec 2026 11:15:34 +0100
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
Subject: Re: [PATCH net 01/11] mptcp: reset MP_JOIN subflows on simult connect
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, cuitao@kylinos.cn, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-1-ab56669a26ee@kernel.org>
 <179867515210.2435140.17488578973868438005@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179867515210.2435140.17488578973868438005@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 31/12/2026 00:59, netdev-bot+sashiko@kernel.org wrote:

(...)

>> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
>> index 0352a7ea8960f..d9f88f73ab157 100644
>> --- a/net/mptcp/subflow.c
>> +++ b/net/mptcp/subflow.c
>> @@ -1987,6 +1987,15 @@ static void subflow_state_change(struct sock *sk)
>>  
>>  	__subflow_state_change(sk);
>>  
>> +	/* simult connect: the peer's HMAC was never checked */
>> +	if (unlikely(subflow->request_join && !subflow->mp_join &&
>> +		     sk->sk_state == TCP_ESTABLISHED)) {
>> +		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_MPJOINSYNACKNOMPJOIN);
> 
> [Severity: Low]
> This isn't a functional bug, but should the descriptions of
> MPTCP_MIB_MPJOINSYNACKNOMPJOIN be widened now that it is also incremented
> when no SYN/ACK has been received?

(...)

> Could the two comments be updated to mention the simultaneous connect case,
> or would a separate counter be preferable?

Neither: here too, no SYN/ACK with a valid MP_JOIN has been received,
see the notes. And this case is too rare to have its own counter.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

