Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641419;
	b=ZvCFB5oJcd8/joSVt0PtiezkhC3iMuqv0tqewuRi+O2EjaYQr+fgj7ZeIiGjf1YZsau/
	 /DWw7F+P1G9dJbdKossKMhYev80MpIC3Kpk4OwtnOdYkzKdwjIBHASCSDEQLDbJ01HyBo
	 qtNl430smg6YZtybylt40IojMjpUUzNeUY88NwwaVaU0vWPtX2VvqMIumHYnPC9+Ps7Ql
	 nOQ5meQtmSd0HGuxYyqNOCjmzzVHyw83au9dkKySByHnrQHaBalsTqJMhXW0PIFQrbaB6
	 u5Fv50ivW272XvgQA+7T10Qpy1Sq4UDDt2UBnLVw64PkFA+tzD1rQ8XxqWIcnVfEsMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641419;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CaoVc6oEq6FTCmFSYFnEbat1FIiu86FzaPk4Dq+zvCs=;
	b=zE8vNm6xsOfqhXrYs5WGDgwvEcVNYLVCIOsD6SaZ8pmdmKzJBqA6Rwy7QK8824J7xShz
	 ILSVC4jpPbKqXETD+RyasDGX3i5G/73f8L54WQWVE2rz2k7DyLK1DZr3SzbtU95bRRHXX
	 +b3I41anYTeA+15lfZAxzp7PPbyfw/LdgKD/TBMD2vhIQamkJ5/HJvskgSDBZ4t46MQvS
	 ZLDfpSKjl9lS7cawsRQvLJbA47Nys+iC48kkY/ClfHTQqBBpGjCIHh2vJ0FUH6cNIBEH3
	 mnNdgUq0xJxr1ZOGB7lWcSEg0QFs6OZAn0+DCwLEnXHtr+cYVzFt+jJPg53zq9dDF0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtT0HCiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6728E606A32E
	for <mptcp@lists.linux.dev>; Sat, 19 Dec 2026 00:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtT0HCiZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C88A71F000D9;
	Sat, 19 Dec 2026 00:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797641419;
	bh=CaoVc6oEq6FTCmFSYFnEbat1FIiu86FzaPk4Dq+zvCs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dtT0HCiZCirPYdFBjEUAHy0R2z2dt3kntbBPZHkryCM4TElxkuQmTxDC5WJeiEGbk
	 sUQ2hPEJ/CdduBreLpVZUyxHp3CvGOi86H9fvPLa8jP0E7WX0geFB1cVvRghmYPFbk
	 VwYKbf6WLmXaNIp0mQIc2fBasbygffzY04xv/SLtEyZp5wmHOnZxmjOlusA8+IFgRv
	 HBEu9LfOgmo6KEroTyxEpTjeUNl9ucXG51ZFwQVyOyTSulsltMAzjyyvmSYk0yOpW2
	 k90fdOu3KrwCh4QAsu301gQjLdJQQRpUacz8lkDW16rGYlDeDgSbcrJ5dnJGqrQoDD
	 rOfv9JT1uuWEw==
Subject: Re: [PATCH mptcp-next v4 2/6] mptcp: reject MP_JOIN earlier
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Sat, 19 Dec 2026 00:50:18 +0000
Message-ID: <179764141836.3145.11110025828832749688@kernel.org>
In-Reply-To: <20261217-mptcp-reset-mpj-early-v4-2-a171e6dc2bfc@kernel.org>
References: <20261217-mptcp-reset-mpj-early-v4-2-a171e6dc2bfc@kernel.org>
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

- [Low] The commit message does not say that this patch moves the SYN-
  cookie MP_JOIN rejection from the MPJoinRejected counter to the new…

--

mptcp: reject MP_JOIN earlier

This patch moves the mptcp_can_accept_new_subflow() check to
subflow_token_join_request(), so it runs at SYN time for every SYN +
MP_JOIN, not only for SYN cookies. Disallowed joins are now rejected
before the 3WHS completes. A new MPJoinDisallowed MIB counter tracks
them.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 12326aae75f88..af21d48a5c9fb 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c

[ ... ]

> @@ -126,12 +127,24 @@ static struct mptcp_sock *subflow_token_join_request(struct request_sock *req)
>  	msk = mptcp_token_get_sock(sock_net(req_to_sk(req)), subflow_req->token);
>  	if (!msk) {
>  		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINNOTOKEN);
> +		*reason = MPTCP_RST_EMPTCP;
> +		return NULL;
> +	}
> +
> +	/* Racy check: done again when creating the subflow, then the PM and
> +	 * the fallback are checked at finish_join time.
> +	 */
> +	if (!mptcp_can_accept_new_subflow(msk)) {
> +		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINDISALLOWED);
> +		*reason = MPTCP_RST_EPROHIBIT;
> +		sock_put((struct sock *)msk);
>  		return NULL;
>  	}

[ ... ]

> @@ -283,15 +298,8 @@ static int subflow_check_req(struct request_sock *req,
>  
>  		subflow_req_create_thmac(subflow_req);
>  
> -		if (unlikely(req->syncookie)) {
> -			if (!mptcp_can_accept_new_subflow(subflow_req->msk)) {
> -				SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINREJECTED);
> -				subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
> -				return -EPERM;
> -			}
> -
> +		if (unlikely(req->syncookie))
>  			subflow_init_req_cookie_join_save(subflow_req, skb);
> -		}

[Severity: Low]
This isn't a bug, but should the commit message say that the SYN cookie
rejection now goes to the new MPJoinDisallowed counter instead of
MPJoinRejected?

Before this patch, subflow_check_req() bumped MPTCP_MIB_JOINREJECTED when
req->syncookie was set and mptcp_can_accept_new_subflow() failed. The same
condition now bumps MPTCP_MIB_MPJOINDISALLOWED in
subflow_token_join_request(). The early reject itself does not change for
that path. Only the counter does.

Non-cookie PM-limit rejections are affected too. They used to be counted
as MPJoinRejected when the third ACK arrived. Now they are counted as
MPJoinDisallowed at SYN time. After this patch, MPJoinRejected only sees
the late, racy rejections from subflow_syn_recv_sock() and
mptcp_finish_join().

The body only says:

    This changes the behaviour, and the new behaviour is tracked with the
    MPJoinDisallowed MIB counter.

The SYN cookie counter switch is only mentioned in the v2 changelog ("no
more special case for syncookie, switch to new counter"). That text is
dropped when the patch is applied. The next patch in the series,
"selftests: mptcp: join: adapt to MPJ rejected earlier", does reflect the
counter split in the selftests.

Since both counters are visible from userspace through nstat
(MPTcpExtMPJoinRejected and MPTcpExtMPJoinDisallowed), could this be
mentioned in the commit message?

Also, the existing comment in net/mptcp/mib.h was not updated:

    MPTCP_MIB_JOINREJECTED,		/* The PM rejected the JOIN request */
    MPTCP_MIB_MPJOINNOTESTABLISHED,	/* MP_RST: JOIN on not-fully-established msk */
    MPTCP_MIB_MPJOINDISALLOWED,	/* RST JOIN early: not-fully-established msk or PM */

Both descriptions now cover PM rejections. Could the JOINREJECTED comment
say that it only counts rejections from the later checks?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc%40kernel.org
