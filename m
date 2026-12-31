Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682725;
	b=ummBZ9bj1YXIE+UjK0y/dz/wLrtKZEfV1csaDIN2X8Q9ldYT4ii8X74DYcBhuWzoxF06
	 d0sxCPdO5v5Lt4zM2XJXmv5mHxs2PJ/jO1fMWcCcXjc2Fi0N1QGpPwX/Ujd2KS8jO8sNA
	 W9b1HVT2rZFOsplnSWYftSpudhRHYIccaF2/MCEsHNod3/3CfwIzWBUpfgNI5A2NfB7Ie
	 mNMAizxnqqqcCnbMX1eLaE3FSBI2ddMiRD8CQhidEuV/kffRkJROUIkTW/yHzXo2UdAjM
	 JyW0Qhom765SCqBzgwQ7aFGkDmO9tFAT7uLGCkHVU0OWMM5cvcN8g0r6pbfFwzoofyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682725;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JLLDUOhO/xoA2fTTBWk/NP5Om8TmwQDKoAwreBxtoUU=;
	b=tFHZJaF88UVZ+lnrSnuibF7+ho++keYq2yV/z2ekNUodQAkYmXpPPPQlweJrfz5OMXVA
	 0mNVnOdJ4Vt7DprJpHR7QWLfTjIia+cZAuC5xc431bYA4tdWenOTHevEkOOz4YpgbBc2f
	 LRE0duxV8wLK3caRY9HWZ2pu63GYfVnnNnqOWns0HUB1lSIq+wMfzgWJAXvp2LvL/k/pX
	 AFpMJVRuNshiZirNrXzgQ/YcEQBHBpg4j6xdPDHFTZPAiX6lCcWk/NjuAXqWrsbN9RUIm
	 WTPpSehzbrmZnMnZT5KSwyO6HLmsQSlQFj/ETuv64IMlOygGxpFWibN2ondwRfdW9Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCeP5ye6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E702606A684
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 02:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCeP5ye6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07C101F000DD;
	Thu, 31 Dec 2026 02:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682725;
	bh=JLLDUOhO/xoA2fTTBWk/NP5Om8TmwQDKoAwreBxtoUU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XCeP5ye6DzDzNyfHsELg9abAxC6GTGfWME4h0zZFIfjUFRM7K/heUpjv9TFn6rFqD
	 FX5ztCwDep2lv0yKIQpCF0EGB7KAz/PKuwdF6i2BVmR4QUVee8M6oT37PCUP8uRw+Z
	 Jnm9ayMFCd3aQdX9FCYjHmjTGIH5W75a7Qkrrcy/JF+bxJIwUVFMoZO2QHbtpU+YAc
	 OOhFxgbrrDUaTZv5DhrFbo08IUPK5Xpi1QY5vkXVvHEo3/T0WGEFGuuYbRWxZcuJNm
	 cMkzWj0pCiMyvJIpdV3YSRWAEvZ0JV1eIqltJo6XrFBhUE65Z/N+S93mloFVkdDqBB
	 elpNoWI80qtYQ==
Subject: Re: [PATCH mptcp-net mptcp-next v8 2/9] mptcp: syncookies: retry if
 token bucket is full
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Thu, 31 Dec 2026 02:05:24 +0000
Message-ID: <179868272461.3131.12190884995449989078@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-2-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-2-97918e12732b@kernel.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix only adds a non-reserving check at SYN time in
  mptcp_token_exists() (net/mptcp/token.c:269-271).
- [Low] The commit message only describes retrying when the token bucket
  is full, but the new condition in mptcp_token_exists()…
- [Low] After this patch, mptcp_token_exists() (net/mptcp/token.c:259)
  returns true for tokens that do not exist: when the token is 0, or…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but
  mptcp_token_exists() (net/mptcp/token.c:259-287) still does not cover…

--

mptcp: syncookies: retry if token bucket is full

With SYN cookies, the token is only checked, not reserved, when the SYN is
received, and it can then be refused at ACK time if its bucket is full. This
commit makes mptcp_token_exists() also return true when the bucket is full, so
that another key is tried or the connection falls back to TCP. The chain_len
updates are annotated with WRITE_ONCE() to match the new lockless read.

> Also check that when receiving the SYN: another key is then used, or the
> connection falls back to TCP after a few attempts, as without SYN
> cookies.

[Severity: Low]
This isn't a bug, but could the commit message also mention the zero token
case?

The new condition in net/mptcp/token.c:mptcp_token_exists() also returns true
when the token is 0, whatever the bucket occupancy:

	if (!token || READ_ONCE(bucket->chain_len) >= TOKEN_MAX_CHAIN_LEN)
		goto found;

When a random key hashes to token 0 for a SYN handled with cookies,
subflow_check_req() now picks another key or falls back to TCP. Before, such a
token was accepted at SYN time and then refused at ACK time by
__token_bucket_busy().

The change looks correct, but the description only covers full buckets.

> diff --git a/net/mptcp/token.c b/net/mptcp/token.c
> index 3429b43a9f7c3..0cb3b11169df6 100644
> --- a/net/mptcp/token.c
> +++ b/net/mptcp/token.c

[ ... ]

> @@ -266,6 +266,10 @@ bool mptcp_token_exists(u32 token)
>  	rcu_read_lock();
>  	bucket = token_bucket(token);
>  
> +	/* Refused later on, when adding it: see __token_bucket_busy() */
> +	if (!token || READ_ONCE(bucket->chain_len) >= TOKEN_MAX_CHAIN_LEN)
> +		goto found;

[Severity: High]
Can the client still end up connected with its data never reaching the server
if the bucket fills up between the SYN and the ACK?

This check in mptcp_token_exists() is a lockless snapshot that reserves
nothing, and the ACK path is unchanged. If the bucket is full when the cookie
ACK arrives, mptcp_token_new_request() returns -EBUSY, and the error is
returned as is:

net/mptcp/subflow.c:mptcp_subflow_init_cookie_req() {
    ...
		subflow_req->local_key = mp_opt.rcvr_key;
		err = mptcp_token_new_request(req);
		if (err)
			return err;
    ...
}

The packet is then dropped without a reset:

cookie_v4_check()
  cookie_tcp_check()
    cookie_tcp_reqsk_alloc()
      cookie_tcp_reqsk_init()
        mptcp_subflow_init_cookie_req()    <- -EBUSY
      reqsk_free(req), return NULL
  goto out_drop

tcp_v4_do_rcv() then returns 0 on the NULL socket, so the client gets no
signal. Retransmissions carrying the same key are dropped as well, for as long
as the bucket stays full.

For example, with chain_len == 3, several in-flight cookie handshakes can all
pass the new check for the same last slot. Outgoing connections and non-cookie
requests can also take that slot.

The commit message says:

  There is still a small window where this bucket can be filled by other
  connections before receiving the ACK, similar to the one where another
  connection can use the same token.

Are these two windows really comparable? A token collision needs a 32-bit
match, while a bucket collision only needs the same bucket index, out of about
one bucket per MB of memory, with 4 slots each.

Could the ACK path fall back to TCP instead? The commit in the Fixes tag,
c83a47e50d8f ("mptcp: subflow: add mptcp_subflow_init_cookie_req helper"),
says this about a token registered in the meantime:

  If it was, the connection needs to fall back to TCP.

Would it be enough to return 0 with mp_capable left at 0 on -EBUSY?
subflow_ulp_clone() already creates a plain TCP child in that case:

net/mptcp/subflow.c:subflow_ulp_clone() {
    ...
	if (!tcp_rsk(req)->is_mptcp ||
	    (!subflow_req->mp_capable && !subflow_req->mp_join)) {
		subflow_ulp_fallback(newsk, old_ctx);
		return;
	}
    ...
}

[Severity: Low]
This isn't a bug, but does the name mptcp_token_exists() still match what the
function returns?

With this early exit, it returns true for tokens that do not exist: when the
token is 0, or when its bucket already holds TOKEN_MAX_CHAIN_LEN entries. The
function name, the found label and the uncommented declaration in
net/mptcp/protocol.h still describe a pure existence test.

The only caller, subflow_check_req(), handles the new meaning correctly. Could
the helper be renamed, or get a kernel-doc comment describing its return
value?

> +
>  again:
>  	sk_nulls_for_each_rcu(sk, pos, &bucket->msk_chain) {
>  		msk = mptcp_sk(sk);

[Severity: Low]
This isn't a bug introduced by this patch, but should mptcp_token_exists()
also look at the pending requests in bucket->req_chain?

Only bucket->msk_chain is walked here, while the check done at ACK time also
refuses tokens held by a pending request:

net/mptcp/token.c:__token_bucket_busy() {
	return !token || t->chain_len >= TOKEN_MAX_CHAIN_LEN ||
	       __token_lookup_req(t, token) || __token_lookup_msk(t, token);
}

In SYN cookie mode, subflow_check_req() therefore accepts a generated token
equal to one held by a pending request. If that request, or the msk created
from it, is still present when the ACK arrives, mptcp_subflow_init_cookie_req()
gets -EBUSY and the ACK is dropped.

This needs an exact 32-bit token match with a randomly generated key, so it is
very unlikely in practice.

The new comment points to __token_bucket_busy() without saying that pending
requests are not checked. Could req_chain be walked as well, or could the
comment say that this case is deliberately ignored?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-reset-mpj-early-v8-0-97918e12732b%40kernel.org
