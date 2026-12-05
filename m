Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451712;
	b=0feciC89Bm9YW38GI/6Exn1uIo/gU45tsTw56V3Dt66o5o5zF6FOdngdQFiwWwl4J9do
	 MJwTtjWyoG1n6wvfuBioEyoN/x4rBvcCC24fIoCncobr5R7dsIhDcn7wKovReEQXdVn6l
	 IGhv1BhnXcJk0khw/a3NKcUBI1EulrDD/Y/fJIfH5bn4K9DMvrH/75Uyg5udaAvUClKSM
	 lyhLAIKjCsOcdgnZJHOjT9yXJBc2DOgFIG986PnKJskP6CjL7R/86k/h9cwzBvF3JmfzM
	 TB9mHzySxSHR0DBY90MXhnggUkdDnPD/vdpdjal2ruLuV5Mr5/qM+Dj26mGK5oGfg5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451712;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+E/+jo/d2Iiac1iiIPfPeWYQ/If2vMEDaXPGBA9PL98=;
	b=0U4C2IEs+hpJptiBNV03USxXoHgh7JR9ZeUbx2f213AFj2KREhW+bMgyIQ85EZM8cTOi
	 ujl1+RionNn4qMbSdYOkmzXAP5tsw2XSVJcnjzLgaZOWuVEHIJextwyKUO0eujeqDwaYx
	 ZAOdclqK+4nkcStoiXxF+IZf9SqLiGHcZ0eMbtoZ7mHD9faRutgsm3IbRQNa+I+VEjai9
	 cUUdUaNI6Ls6lZdQ8vzxLYG9KR0HP9Q2fjLlpg819FW3TpKqUdRaPU4DsXvMsbDJQg0Sn
	 A4UIh7x5C5wmSSJUsV+X8yuPg/YYCCkt9jJ5kv1Qnuh/QPkUTn0dxs5WNttrRj8/RjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBooEsJh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF43606A322
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 06:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBooEsJh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 333B91F0092B;
	Sat,  5 Dec 2026 06:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796451712;
	bh=+E/+jo/d2Iiac1iiIPfPeWYQ/If2vMEDaXPGBA9PL98=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NBooEsJhkJH57FHoyIcTPvdtzcAOPo7ycbrIUd0mq76elo57rTtTWf4SsNk+LKbKm
	 kq7jsUBXHIFw1FNmAuOFt/xwd4DV8cSyOpiXBNkLbQ8jRjtdehavW2EElmBPmgzDOc
	 kWGDYyip5fKniD2jvwcJ56oFWbFZSUJ3kIkkqsAEd0j58135XQ/+7upJJ4ERZDpmgk
	 u6d8mNo/mdJw6KzBDwILj8g5wbuXZZuENPGstkXZpF7yFyfCxhzmPcjOIGdAdJ6C9F
	 djc9HuV08dCyPZMxz298K9CwwJwkVskcoBtGsw1Qh7jmREqjWNYDx0kjUJahexuKDv
	 OEx4RFV8TJGTA==
Subject: Re: [PATCH mptcp-next mptcp-net v7 6/6] mptcp: count the DATA_FIN in
 mptcp_inq_hint
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc:
 mptcp@lists.linux.dev, pabeni@redhat.com, geliang@kernel.org, kuba@kernel.org
Date: Sat, 05 Dec 2026 06:21:51 +0000
Message-ID: <179645171175.3143.10537289200338346238@kernel.org>
In-Reply-To: <20261203-mptcp-fixes-for-siocinq-v7-6-e6d589de9cf8@kernel.org>
References: <20261203-mptcp-fixes-for-siocinq-v7-6-e6d589de9cf8@kernel.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In fallback mode, mptcp_inq_hint() counts the FIN only through
  the msk SOCK_DONE flag.
- [Low] mptcp_inq_hint() reads the MPTCP_FALLBACK_DONE bit
  (__mptcp_check_fallback()) before it reads msk->rcv_data_fin,…

--

mptcp: count the DATA_FIN in mptcp_inq_hint

This commit changes mptcp_inq_hint() to always start from
mptcp_data_avail(). It then adds one byte for the DATA_FIN when SOCK_DONE
is set, or when not in fallback and mptcp_rcv_data_fin_in_seq() reports
the DATA_FIN in sequence. The aim is to match TCP, where the FIN is
counted in TCP_CM_INQ until it is read.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 1d330c5d09f42..e0e6266e11c85 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2487,22 +2487,17 @@ static bool mptcp_move_skbs(struct sock *sk)
>  static unsigned int mptcp_inq_hint(const struct sock *sk)
>  {
>  	const struct mptcp_sock *msk = mptcp_sk(sk);
> -	const struct sk_buff *skb;
> +	u64 hint_val = mptcp_data_avail(msk);

[ ... ]

> -	if (sock_flag(sk, SOCK_DONE))
> -		return 1;
> +	if (sock_flag(sk, SOCK_DONE) ||
> +	    (!__mptcp_check_fallback(msk) &&
> +	     mptcp_rcv_data_fin_in_seq(sk, NULL)))
> +		hint_val += 1;

[Severity: Medium]
In fallback mode, can this still miss the FIN in the case the
fallback_fin.pkt reproducer covers?

With fallback, the FIN is counted only through the msk SOCK_DONE flag.
For a fallback FIN, that flag is set only by mptcp_check_data_fin(),
which runs from the worker:

net/mptcp/subflow.c:subflow_sched_work_if_closed() {
    ...
	if (__mptcp_check_fallback(msk) && subflow_is_done(ssk) &&
	    msk->first == ssk &&
	    mptcp_update_rcv_data_fin(msk, subflow->map_seq +
				      subflow->map_data_len, true))
		mptcp_schedule_work(sk);
}

If the reader is blocked in sk_wait_data(), the msk is not owned, so
__mptcp_data_ready() moves the data straight into the msk queue:

net/mptcp/protocol.c:__mptcp_data_ready() {
    ...
	if (!sock_owned_by_user(sk)) {
		/* Wake-up the reader only for in-sequence data */
		if (move_skbs_to_msk(msk, ssk) && mptcp_epollin_ready(sk))
			sk->sk_data_ready(sk);
    ...
}

The woken reader then takes the msk lock and copies the data. The
backlog is empty, so mptcp_move_skbs() and mptcp_check_data_fin() never
run in the recvmsg path. The worker can't run in time either, because
the reader holds the msk lock.

At that point mptcp_inq_hint() sees SOCK_DONE clear. The second term is
skipped because __mptcp_check_fallback(msk) is true.

Wouldn't TCP_CM_INQ then report N (or 0 once everything is read), where
TCP would report N+1 (or 1)? It looks like the reproducer passes only
when the worker runs before recvmsg().

mptcp_check_data_fin() already tells a FIN apart from an RST in
fallback:

net/mptcp/protocol.c:mptcp_check_data_fin() {
    ...
		if (!__mptcp_check_fallback(msk) ||
		    (msk->first && sock_flag(msk->first, SOCK_DONE)))
			sock_set_flag(sk, SOCK_DONE);
    ...
}

Could the hint combine that msk->first SOCK_DONE test with
mptcp_rcv_data_fin_in_seq(), instead of excluding every fallback case?
mptcp_inq_hint() always runs under the msk socket lock, so msk->first
can be read there.

[Severity: Low]
Is there an ordering issue between the fallback check and the loads in
mptcp_rcv_data_fin_in_seq()?

The MPTCP_FALLBACK_DONE bit is tested before rcv_data_fin,
rcv_data_fin_seq and ack_seq are read. No lock or barrier ties the two
checks together, and the reader holds only the msk socket lock.

Both values are written from softirq:

- __mptcp_try_fallback() sets the fallback bit under msk->fallback_lock,
  for example from check_fully_established() or
  subflow_check_data_avail().
- subflow_sched_work_if_closed()->mptcp_update_rcv_data_fin() publishes
  the dummy DATA_FIN.

A possible interleaving:

CPU0 (msk lock owner)         CPU1 (softirq)
mptcp_inq_hint()
  __mptcp_check_fallback()
    returns false
                              __mptcp_try_fallback()
                                set MPTCP_FALLBACK_DONE
                              subflow RST
                              subflow_sched_work_if_closed()
                                mptcp_update_rcv_data_fin()
                                  rcv_data_fin_seq = map_seq + map_data_len
                                  rcv_data_fin = 1
  mptcp_rcv_data_fin_in_seq()
    rcv_data_fin == 1
    ack_seq == rcv_data_fin_seq
  hint_val += 1

Take an active-side msk that has received no data since the fallback.
There, map_seq + map_data_len equals ack_seq, because
mptcp_finish_connect() initialises subflow->map_seq to ack_seq.

Wouldn't this count the spurious FIN byte on RST that the commit message
says excluding fallback avoids? On weakly ordered CPUs the two loads
could also be reordered.

Would reading rcv_data_fin first (with smp_rmb()) and checking the
fallback bit afterwards close most of this window?

>  
> -	return 0;
> +	return (unsigned int)hint_val;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8%40kernel.org
