Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955116;
	b=0JU3sQ7oBXFVQaxR4/Gn8sgOibzhRRpKIShJloW+Vu1ADoNP+9udv0P/cZJaq92dI44i
	 CPvMHsJHx6r7VO0/y2Pv/Uwb0Dabzy2eCYrSfm69fAVoh78+hk6+LNQYSBzmO6/DFZjls
	 t9hnOi1qQPUeUkel8n8sfP+HZh0cd6cqATM/+O55e2emfygcs5Lhxc7SbukEY8txNjyDk
	 pK4QGKSsnqCTupRsT7FvAnfOmv0BS/h2rB6YVsntcExbFZWBh19mlD8kZKoaMUa2+kclo
	 H67ZPPOjJbhMPq5jb+kshkU1VkJ+Iz2ryuo6/2YwchDkQC7L9kiZkU8BzglJaPZI6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955116;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:From:To:Cc:References:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Rq2bh2CuKgYpLEH6uucpN5aa4BXWm2DJ/UsK8EtnQnY=;
	b=z/JC6YIp48kJ+d20oB/6y5NmakDCqo911dYocqMUXU+PbeDS7yCGlpkbezcWsiPeTtZi
	 z0Al2s3q7sK175wwJpm4ODuxOqCWAcxLm08TQaUGuwJkqd9HgAelf+gSuyv0GQqjZ0yVr
	 Cn9habPi9NmbDu/w4Rd36OucXkgs4nwEvqXAaCmQJ6Rp7pAxMgRjHh8h2Mx20ZlJKsPFf
	 p+URekqdLVpf8ydJHe0tl33gXzwzZtNzAcvvrQ2ZdfLIamdo1qm6RgZ4i/1JkC5SsIjPP
	 ErVzXuR6IEE4h2psz/cU+YKlGmkPHXlTfwVrJCJUaYB8GsJk2W/rquR/IygCdY3N/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6Cfk99C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B9B606A31A;
	Tue, 22 Dec 2026 15:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6Cfk99C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B36561F000DA;
	Tue, 22 Dec 2026 15:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955115;
	bh=Rq2bh2CuKgYpLEH6uucpN5aa4BXWm2DJ/UsK8EtnQnY=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=V6Cfk99CxiNW2TKHWa15ORtOk5Qie5nKLH6QBiCJFKOp2DK84Trdyzb7B10vrgob9
	 i629DgCUNGTzT+iycLGvWveIp3uZGmyuVLNTcWRZGzoModPhMBbqOTZaDvuNzfbduC
	 Ril4vNNhabIUOPpBsA79a1bczDB/376d95GSJXLaxbHX6bSgv3g5gRD0hbl2mpIQ5W
	 d+HApbYU3tdaLTXyrdeEMHL6IapL7Bi8+u6wi8HrJpdQMyoMOo0zgOZjntP04jIcbF
	 a/z4MPedRBREUgpj3AiZwwJ3YdZrIEWMmDBGlsQh7ADC8BFYtIHv5BeJltGSfQxltR
	 4hOR92iGH/2WQ==
Message-ID: <184d7e16-8941-4f45-bcbc-532e05c7a65a@kernel.org>
Date: Tue, 22 Dec 2026 16:58:29 +0100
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
Subject: Re: [PATCH net] mptcp: fix 32-bit jiffies wraparound in
 mptcp_reset_tout_timer()
Content-Language: fr
From: Matthieu Baerts <matttbe@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Mat Martineau <martineau@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Geliang Tang <geliang@kernel.org>, Simon Horman <horms@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>, llvm@lists.linux.dev,
 netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261214181332.532193-1-irogers@google.com>
 <3005c1c3-b7f4-4ff8-a065-f7ed8a314ef1@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <3005c1c3-b7f4-4ff8-a065-f7ed8a314ef1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ian,

On 18/12/2026 10:03, Matthieu Baerts wrote:
> Hi Ian,
> 
> On 14/12/2026 19:13, Ian Rogers wrote:
>> In mptcp_reset_tout_timer(), `icsk_mtup.probe_timestamp` stores a 32-bit
>> `tcp_jiffies32` timestamp (often in the past, e.g. set via
>> `tcp_jiffies32 - (mptcp_close_timeout(sk) + 1)`). Commit b169e76ebad2
>> ("mptcp: fix possible integer overflow in mptcp_reset_tout_timer") added
>> an `(unsigned long)` cast to fix the non-wrapping case on 64-bit kernels:
>>
>>   close_timeout = (unsigned long)inet_csk(sk)->icsk_mtup.probe_timestamp -
>>                   tcp_jiffies32;
>>   close_timeout += jiffies + mptcp_close_timeout(sk);
>>
>> However, promoting `probe_timestamp` to `unsigned long` before
>> subtracting `tcp_jiffies32` still breaks whenever `probe_timestamp` and
>> `tcp_jiffies32` straddle a 32-bit jiffies wraparound (which first
>> happens 5 minutes after boot due to `INITIAL_JIFFIES`, and every ~49.7
>> days thereafter at HZ=1000). When `probe_timestamp` is just below 2^32
>> and `tcp_jiffies32` has wrapped past 0,
>> `(unsigned long)probe_timestamp - tcp_jiffies32` evaluates to a positive
>> value near 2^32 instead of a small negative delta, arming
>> `mptcp_tout_timer` ~49.7 days in the future.
>>
>> Read `jiffies` once into `now` inside the `probe_ts` branch, compute the
>> signed 32-bit difference `(s32)(probe_ts - (u32)now)`, and sign-extend
>> it to `long` before adding to `now + mptcp_close_timeout(sk)`. This also
>> avoids two separate volatile reads of `jiffies` and skips reading
>> `jiffies` and calling mptcp_close_timeout() when `probe_timestamp` is 0.
> 
> Thank you for fixing this! It looks good to me, just a small note.
> 
> Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> 
> (...)
> 
>> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
>> index cef861ea026e..12ef18ac4734 100644
>> --- a/net/mptcp/protocol.c
>> +++ b/net/mptcp/protocol.c
>> @@ -3123,19 +3123,23 @@ clear_scheduled:
>>  void mptcp_reset_tout_timer(struct mptcp_sock *msk, unsigned long fail_tout)
>>  {
>>  	struct sock *sk = (struct sock *)msk;
>> -	unsigned long timeout, close_timeout;
>> +	u32 probe_ts = READ_ONCE(inet_csk(sk)->icsk_mtup.probe_timestamp);
>> +	unsigned long timeout;
> 
> Sorry for this picky note, but in net, variables are declared by
> following the reversed Xmas tree order:
> 
>   https://docs.kernel.org/process/maintainer-netdev.html
> 
> So it should be:
> 
>   struct sock *sk = (struct sock *)msk;
>   unsigned long timeout;
>   u32 probe_ts;
> 
>   probe_ts = READ_ONCE(inet_csk(sk)->icsk_mtup.probe_timestamp);
> 
>   if (!fail_tout && !probe_ts)
>           return;
> 
> TBH, I would be fine to let this pass, but on the other hand, I guess we
> will get annoying patches trying to fix this later...
> 
> Do you mind fixing this in a v2, please?

Because of the period of the year, plus you are certainly busy with
other things, I will apply this patch in the MPTCP tree with the two
small fixes I mention, and send it later. So we don't forget about it :)

pw-bot: cr

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

