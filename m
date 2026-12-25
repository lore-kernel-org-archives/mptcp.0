Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158462;
	b=A4hVknoME9O4VGRC37lJXxIv5lK8uXGdDtTl4unG6pENqpo2L4tfIQhK53FBQrMT6VKY
	 AFuN24ieDcXLr5Ki/0yju8hXcXjTxsofjYUtqfK5eOB/mV/PNWbszHQHUJzoIbp37aCUB
	 B4kJKK8AwWeLxHQb8lnlXk+sl8OFmFPcLaqYHN5ZTXlEJzT1qklXXSyH9G1sn3veqNDc9
	 c2nWG+2ylGWuzL5BhH38Xh9mOLLMckkr4bYMCyvlHSyedpU5AuJiQAA2Q+8AY+HAv/e9i
	 s8X2NOSknWtQAX0wONiMQDxxWexSyQN114KCMbd/BY+lV7VS9F+gaUuuW6vA8jPWlgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158462;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ugA7gvNKxEQa6BA837GVpYDReJh+9qqPnBpmQxRcUp4=;
	b=eW2lnejZJiMAAyIHeLHX1R/XGl8/RcR4QAf0dPhhnvN0338uXtUVFS7F5fHJDE+huBrY
	 rdUE+de/koi0082nLqKqriokLFdUj5skgSZQJ8jgpPRFwu5JQfaEgRKnmQYQHlADIeVLB
	 8ia4a8ne5jFz9M6fnlPvFj60zqsmSdE6DXeXJLQOP6o5Hs1G+p6+vLhjYE29hrzKftQNs
	 i/5OnaBLUWZ7a85PJTaJDleEKuya6g3GHnf4C2thutyKgAwbK6/ke5TYxloi1gZu7oTmD
	 SHCfghuePoTk9OVh24QzkFPvam7fwAyYC5UaMXI1z16nkLiaADakN2+372LgIutcBQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAg7jSJ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63E7606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 00:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAg7jSJ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6741F000DE;
	Fri, 25 Dec 2026 00:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158462;
	bh=ugA7gvNKxEQa6BA837GVpYDReJh+9qqPnBpmQxRcUp4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WAg7jSJ2lulwoP+S/AlQb8+PTq9Qncmkn0poyZzBMHQfD46Goxjo3L2PG+LA7tu9E
	 xSfM5r6A/vvFK5JXFa/N9332m7D37HjClmUEw3XagL06bq1T0L2HvKjM+8fW5uMiR0
	 rzwInKisI95REylKff6BcO7JX5a3wV3mzpLWJ1eTonm3C72hsywnhbEBIO4P8Xb7It
	 Miu5HzB9JU2Ps7YbGNwE24i8JS73/h1NRe5+yyVjJzzhzrShkGDUIJwfaQhh5p+XQ8
	 dHVcdvmtoM/rR+z6VN+HMUq7uRae8XwkjXvAgMbCVC7GHdXnzvPCjVwtDafEqeLdM8
	 WtmyAuGI6tmmQ==
Subject:
 Re: [PATCH mptcp-next v7 6/9] mptcp: subflow: split subflow_check_req()
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 25 Dec 2026 00:27:41 +0000
Message-ID: <179815846168.3131.6829835066110389644@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-6-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-6-b2675bf64324@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new comment in subflow_check_req_mp_join()
  (net/mptcp/subflow.c:171) says "The msk refcount will be decremented…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the SYN-
  cookie branch of subflow_check_req_mp_capable()…
- [Low] This problem wasn't introduced by this patch, but the header
  comment of subflow_check_req() (net/mptcp/subflow.c:263-267) documents…
- [Low] This problem wasn't introduced by this patch, but the comment
  above subflow_req_create_thmac() (net/mptcp/subflow.c:104) says…

--

mptcp: subflow: split subflow_check_req()

This commit splits subflow_check_req() into two helpers,
subflow_check_req_mp_capable() and subflow_check_req_mp_join(), and folds
subflow_token_join_request() into the latter. It is meant as a refactoring,
except that subflow_req->msk is now set earlier, so the msk reference is
dropped by the request destructor on the early MP_JOIN error paths.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 522f7e4a72c0f..68075f9f036db 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -117,43 +117,6 @@ static void subflow_req_create_thmac(struct mptcp_subflow_request_sock *subflow_
>  	subflow_req->thmac = get_unaligned_be64(hmac);
>  }
>  

[Severity: Low]
This isn't a bug introduced by this patch, but should the comment above
subflow_req_create_thmac() in net/mptcp/subflow.c be updated while this code
is being reworked?

    /* validate received token and create truncated hmac and nonce for SYN-ACK */
    static void subflow_req_create_thmac(struct mptcp_subflow_request_sock *subflow_req)

The function does not validate the token. It only generates local_nonce,
computes the HMAC from the msk keys and the nonces, and stores thmac. It
dereferences subflow_req->msk without a check, so it relies on the caller
having validated the token.

The validation is the mptcp_token_get_sock() lookup and NULL check, which
this patch moves from subflow_token_join_request() to
subflow_check_req_mp_join().

> -static struct mptcp_sock *subflow_token_join_request(struct request_sock *req,
> -						     u8 *reason)
> -{

[ ... ]

> @@ -191,6 +154,112 @@ static int subflow_reset_req_endp(struct request_sock *req, struct sk_buff *skb)
>  	return -EPERM;
>  }
>  
> +static int subflow_check_req_mp_join(struct request_sock *req,
> +				     const struct sock *sk_listener,
> +				     struct sk_buff *skb,
> +				     struct mptcp_options_received *mp_opt)
> +{

[ ... ]

> +	/* The msk refcount will be decremented in subflow_req_destructor */
> +	subflow_req->msk = mptcp_token_get_sock(sock_net(req_to_sk(req)),
> +						subflow_req->token);

[Severity: Low]
This isn't a bug, but is the new comment in subflow_check_req_mp_join() in
net/mptcp/subflow.c accurate for joins that succeed?

subflow_req_destructor() only drops the reference if the request still owns
it:

    if (subflow_req->msk)
        sock_put((struct sock *)subflow_req->msk);

When the third ACK of an MP_JOIN passes the HMAC and
mptcp_can_accept_new_subflow() checks, subflow_syn_recv_sock() moves the
reference to the child subflow:

    /* move the msk reference ownership to the subflow */
    WRITE_ONCE(subflow_req->msk, NULL);
    ctx->conn = (struct sock *)owner;

In that case the destructor skips the sock_put(), and the reference is
released through the subflow context instead.

Could the comment say something like "released in subflow_req_destructor(),
unless the ownership is moved to the subflow in subflow_syn_recv_sock()"?

[ ... ]

> +static int subflow_check_req_mp_capable(struct request_sock *req,
> +					struct sk_buff *skb)
> +{

[ ... ]

> +	if (unlikely(req->syncookie)) {
> +		mptcp_crypto_key_sha(subflow_req->local_key,
> +				     &subflow_req->token,
> +				     &subflow_req->idsn);
> +		if (mptcp_token_exists(subflow_req->token)) {
> +			if (retries-- > 0)
> +				goto again;
> +			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
> +		} else {
> +			subflow_req->mp_capable = 1;
> +		}
> +		return 0;
> +	}

[Severity: Medium]
This is a pre-existing issue, but can the SYN-cookie branch, now in
subflow_check_req_mp_capable() in net/mptcp/subflow.c, advertise a key whose
token cannot be registered when the final ACK arrives?

The branch accepts the key as soon as mptcp_token_exists() returns false.
That helper, in net/mptcp/token.c, only looks for an exact match in the
msk_chain of the bucket.

On the final ACK, the token is registered with a stricter check:

    mptcp_subflow_init_cookie_req()
      mptcp_token_new_request()
        __token_bucket_busy()

net/mptcp/token.c:__token_bucket_busy() {
	return !token || t->chain_len >= TOKEN_MAX_CHAIN_LEN ||
	       __token_lookup_req(t, token) || __token_lookup_msk(t, token);
}

If the generated token maps to a bucket which already holds
TOKEN_MAX_CHAIN_LEN (4) other entries, the SYN-ACK carries MP_CAPABLE with
that key, but the valid ACK then gets -EBUSY. The bucket does not need to
change between the SYN and the ACK. A token held by a pending request in
req_chain, or a zero token, is also missed by mptcp_token_exists().

The error is propagated by cookie_tcp_reqsk_init(), then
cookie_tcp_reqsk_alloc() frees the request and returns NULL, and
cookie_v4_check() drops the ACK.

The non-cookie path handles the same condition by retrying with a new key,
then falling back to TCP. Would it make sense to use the full eligibility
check here before advertising the key, so that the existing retry and
fallback logic covers this case too?

[ ... ]

>  /* Init mptcp request socket.
>   *
>   * Returns an error code if a JOIN has failed and a TCP reset

[Severity: Low]
This is a pre-existing issue, but could this comment above
subflow_check_req() in net/mptcp/subflow.c also cover the errors that are
not JOIN failures?

The function returns -EINVAL for any SYN when md5sig_info is set on the
listener:

    if (rcu_access_pointer(tcp_sk(sk_listener)->md5sig_info)) {
        ...
        return -EINVAL;
    }

It also returns -EPERM through subflow_reset_req_endp() when
listener->pm_listener is set, and the SYN carries either MP_CAPABLE or no
MPTCP SYN option.

With this patch, the JOIN failures all come from subflow_check_req_mp_join(),
so the error returns left directly in subflow_check_req() are the ones the
comment does not mention.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324%40kernel.org
