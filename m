Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797367;
	b=YMjaPwC0Bh90TGhW4KwJvyQGNB2A/Z5nXeKMYT43LrKQxD0eMHJio2+hOa/bpUqFnEsB
	 y2SNjc8xaUpZmr/qJ/ML2n3sMavS9JiGl/naYtynuU0INPVwwRhoMgeltVyr54NxuGqNt
	 Ts9qVniP2FS2oYSG+xPfmG/sMvKy53FnAYWXYTc7CPLl3Nmx0iO6kUe9V+ZiDJM768SCl
	 Vn5wN1BZOqgwdWS5/az3RK/XgPrN4bYFz9yFv0EGmzcejo8QX8IiCg/p84XSzx4HMxjAM
	 gannpLvX8E2/bnEysjKmCjTQbYHXjArFpm9WmnuC006ScsUKiYLXxCTp2g57vdyKPrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797367;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Qat3kBop+79WthjwosCf6FVBPuSkw3EsEQJizRU9u4Y=;
	b=Ce1G59S8WHYXAiJX+F4MKxIQ1UKkZKEWOQNdSaasvDROrx5SLmzfdVahPXNs/MqmDIdb
	 wDF22ptYWjOQqXldBWV1mlCv3eANZUnlQvUfLsRr/KhjuRcXBS3AJ1Bl9B6H9gGAFQCft
	 a8V25uADI9J/01lrMp4QwjbsQmTktGZdihXsrwkRFc4GXBNPeI1/A3bf6sJ9bi9jm3bG1
	 eZwRZJwT8+ti6AgLCPiAV4TV1u2v+5wSInjOnOFB6CrsYlfR5Ghwf0aFj6pJElOeKky3l
	 pMJq78ZzTAHqBNirKuuu3SeHXs7wsVZpFVNeLWknEqhauGf2TejCwZ/mgMz2jML645g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVHCkIio;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A14606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 09:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVHCkIio
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52AB91F000D3;
	Fri,  1 Jan 2027 09:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797366;
	bh=Qat3kBop+79WthjwosCf6FVBPuSkw3EsEQJizRU9u4Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LVHCkIioOhe/KHonf4PvM0kFy+oM7hl5Ide21lfhp37KnPORG3SUwfTuQVRm22xo5
	 LJVuQwtAYDBL/u1R0usqeGGwQ7D2E7mF7X3TnogZCoscO8rN7p9W+dHDE6v+tUMT/D
	 SajfuGiQ8It/xiyvc4K9C7o4OlvregQveJpLOPUrShvQpj6ouJ1IH0TkVp2KTPoIVl
	 YPBM6envNAr5WzIa+g99O7ClzycCqaqoYi/ccJ+aJtxZaXO748DOKvUEfM3Xk+Ik29
	 FILSAubO3FNADGrsna8Tnfh83y63sY+P5gGx54CfwV1RfKDhF1fYKKzrMGNqqjGykq
	 Mazh/FSv8DI0Q==
Subject: Re: [PATCH mptcp-net mptcp-next v9 03/13] mptcp: syncookies: fall
 back if token is refused
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 01 Jan 2027 09:56:05 +0000
Message-ID: <179879736592.3131.9531215469660204167@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-3-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-3-1d4dd1835388@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp_subflow_init_cookie_req() (net/mptcp/subflow.c:328) now
  falls back to TCP on every mptcp_token_new_request() failure,…
- [Low] The new comment in mptcp_subflow_init_cookie_req()
  (net/mptcp/subflow.c:327), "Token not available since the SYN+ACK:…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  of mptcp_token_new_request() (net/mptcp/token.c:97-107) does not match…

--

mptcp: syncookies: fall back if token is refused

With SYN cookies, the token is not reserved when the SYN is received, so it
can be refused when the ACK arrives. The ACK and the following data packets
were then dropped, leaving the client connected without its data reaching the
server. This patch falls back to TCP in this case, and increments
MPFallbackTokenInit.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index b285bf8a7d3c8..dc4a73d7baffd 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c

[ ... ]

> @@ -325,9 +324,11 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
>  			return -EINVAL;
>  
>  		subflow_req->local_key = mp_opt.rcvr_key;
> -		err = mptcp_token_new_request(req);
> -		if (err)
> -			return err;

[Severity: Low]
This isn't a bug introduced by this patch, but could the kernel-doc of
mptcp_token_new_request() in net/mptcp/token.c be updated to match what the
function does? It currently says:

 * It creates a unique token to identify the new mptcp connection,
 * a secret local key and the initial data sequence number (idsn).
 *
 * Return: 0 on success.

The function doesn't create a key. It derives the token and the idsn from
subflow_req->local_key, which the caller has to set first. In
mptcp_subflow_init_cookie_req(), that is the key echoed by the peer:

	subflow_req->local_key = mp_opt.rcvr_key;

It also returns -EBUSY, without any retry, when the token is refused:

	if (__token_bucket_busy(bucket, token)) {
		spin_unlock_bh(&bucket->lock);
		return -EBUSY;
	}

mptcp_subflow_init_cookie_req() now relies on this undocumented nonzero return
to choose the fallback to TCP.

> +		/* Token not available since the SYN+ACK: fall back to TCP */

[Severity: Low]
Is this comment in mptcp_subflow_init_cookie_req() accurate for all the
refusals handled here? It says the token became unavailable after the SYN+ACK
was sent, but the token may already have been unusable at SYN time.

On the SYN, the syncookie path in subflow_check_req() only calls
mptcp_token_exists(), which looks for an exact match in bucket->msk_chain.

On the ACK, mptcp_token_new_request() uses a stricter check:

net/mptcp/token.c:__token_bucket_busy() {
	return !token || t->chain_len >= TOKEN_MAX_CHAIN_LEN ||
	       __token_lookup_req(t, token) || __token_lookup_msk(t, token);
}

If the bucket was already full when the SYN arrived, the SYN+ACK still
advertises MP_CAPABLE, and the ACK is refused with no state change in between.

Would something like this describe all the cases?

	/* Token refused (already used, or bucket full): fall back to TCP */

The later commit "mptcp: syncookies: retry if token bucket is full" in this
series largely resolves the mismatch, but it targets -next while this patch
targets -net.

> +		if (mptcp_token_new_request(req)) {
> +			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
> +			return 0;
> +		}

[Severity: Medium]
Can this fallback in mptcp_subflow_init_cookie_req() downgrade a valid MPTCP
connection to TCP when the token is held by a concurrent request for the same
connection?

With SYN cookies, tcp_v4_rcv() handles packets reaching the listener without
the socket lock:

	if (sk->sk_state == TCP_LISTEN) {
		ret = tcp_v4_do_rcv(sk, skb);
		goto put_and_return;
	}

The 3rd ACK with MP_CAPABLE and the first MP_CAPABLE + data packet could then
be processed on two CPUs before any child is in the ehash table. Each CPU
allocates its own request_sock, but both derive the same token from the same
echoed rcvr_key:

CPU0
mptcp_subflow_init_cookie_req()
  mptcp_token_new_request()
    adds its request to bucket->req_chain, returns 0
  mp_capable = 1

CPU1
mptcp_subflow_init_cookie_req()
  mptcp_token_new_request()
    __token_bucket_busy()
      __token_lookup_req() finds the request from CPU0
    returns -EBUSY
  increments MPTCP_MIB_TOKENFALLBACKINIT
  returns 0 with mp_capable = 0

On CPU1, subflow_ulp_clone() then creates a plain TCP child:

	if (!tcp_rsk(req)->is_mptcp ||
	    (!subflow_req->mp_capable && !subflow_req->mp_join)) {
		subflow_ulp_fallback(newsk, old_ctx);
		return;
	}

Both children compete for the same 4-tuple in tcp_v4_syn_recv_sock():

	*own_req = inet_ehash_nolisten(newsk, req_to_sk(req_unhash),
				       &found_dup_sk);

If the TCP child is inserted first, isn't the MPTCP child destroyed, and the
connection silently downgraded to TCP?

Even when the MPTCP child wins, MPFallbackTokenInit is incremented for a
fallback that did not happen.

Before this patch, the error was returned, so the second packet was dropped
and the first one completed the MPTCP connection.

The window is narrow, and needs packets of the same flow on different CPUs,
e.g. over loopback or veth, or when RPS or the IRQ affinity changes. This
ordering comes from reading the code, it has not been reproduced.

The later commit "mptcp: syncookies: retry if token bucket is full" only
changes the check done on the SYN, so it doesn't address this race.

Would it make sense to keep dropping the packet when the token is held by a
request or an msk with the same 4-tuple, and to fall back only for a real
conflict or a full bucket?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388%40kernel.org
