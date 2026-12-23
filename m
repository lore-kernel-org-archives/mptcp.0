Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013639;
	b=5MUV/EISZ9ShcH0IrwoCvJ1TMRTZW3hIOzIpeN8lvBpluev0PeLU4uUDJwnp6dWvnQpP
	 Yh9dCRsqv+Ij0C1g48bbc58rkc6O4IMSZj0og5qO4dntTK6QXWgG7lo48PzNjKGT2XHwW
	 wmuYFx9xdsId+x5JTPsQOl5R1ZDSb5qaNymS+WW1MzaO3KlAGgTHdHVUGZZDrSJiFq1Fg
	 R2aWIsiEUoXezalMvo+YtnYxymkg/j4RRb0WsqQinr4Id7t8qw+cSziJmQpxfkHSk5hDm
	 Ikje//yaz6JXlt4n/IVU1P0lBCywSj7RUz8e5R6wERM1R26fICFNbwuSz9BgMRG2n6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013639;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kb8brtjG4O5QfL9wW49oC9xwyUdLzOURGyJUjeMEX5k=;
	b=jzJYCbnO7zgR4EZOflwFj4u0zTMkiD2sG85shTZYDEZsXM6qgGhnYCwW8esISyYNnQ7c
	 DQDM+fiK9eH9Ejdf+PBOik0tm2tRfm7v09ybODu/sQ9wu6At+FxTuoPZMZX/JbCvcbi86
	 ofzJ8nuSjUw1yWqkrxX8Su+DNqrlxarV5LBNV0EVTgpJ8SL2QXTkeTzUzEEjE9JomDPgP
	 pac/E/soat/+i4+Koi6OS7oRrrW5lgeGx4ju/yD42SeDYXwc+6N5xzLIhysaHHXmNDAia
	 nV0Si7RtrENjza2R8CSgO77O34FsvuHjqCmabzgssdD62W47WZ6DIHKZrG1b0A55nDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePnVdn0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7630606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 08:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePnVdn0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53E571F000D9;
	Wed, 23 Dec 2026 08:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013639;
	bh=kb8brtjG4O5QfL9wW49oC9xwyUdLzOURGyJUjeMEX5k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ePnVdn0eq44ae3t/et6x8PHT+CFmeqwTjYrPyRRaziz6AsfJJxI7QdRRANt6NCpXw
	 ZTl+eZqmY//J4L7JilY5BqHTRlvI8iQPPmzyeiT9ZguhZWbJSrmrHg1DuOoxNnW+nm
	 4aNMd0q/K702uxv6ZG+fF9YZB5FVIYYzxsjbQgWfKBUwcj8J49/4tAYHYbTmYyhqZa
	 4O2Asypl/UkOMKKrHQapW0qNYBtOAMbz3s+HXpv9QDJw6ckIt2rFtHS/KuXQm5ep28
	 c5+a53rwkB6+ImavQUT9P4uyk5mTqCOr90AE5epO9+3sIBQtCMo2NMV2n+5Lbb+ttQ
	 D4z82gk06e0XQ==
Subject: Re: [PATCH mptcp-next v6 3/8] mptcp: reject MP_JOIN earlier
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Wed, 23 Dec 2026 08:13:58 +0000
Message-ID: <179801363883.3131.17196059083433570834@kernel.org>
In-Reply-To: <20261221-mptcp-reset-mpj-early-v6-3-da404548d8e1@kernel.org>
References: <20261221-mptcp-reset-mpj-early-v6-3-da404548d8e1@kernel.org>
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

- [Low] When only this commit is applied, mptcp_join.sh still expects
  joins refused by the PM to be rejected late, after the SYN/ACK, and…

--

mptcp: reject MP_JOIN earlier

When a SYN + MP_JOIN is received, this commit calls
mptcp_can_accept_new_subflow() early in subflow_token_join_request(),
instead of waiting until the subflow is established. Such joins are now
answered with an RST rather than a SYN/ACK, and counted in the new
MPJoinDisallowed MIB counter. MPJoinRejected is now only used for joins
rejected after the SYN/ACK.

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

[Severity: Low]
Will mptcp_join.sh fail when this commit is tested on its own, for
example during a bisect?

When the new early check fails, subflow_check_req() returns -EPERM.
An RST goes out instead of a SYN/ACK, and MPJoinDisallowed is bumped
instead of MPJoinRejected.

At this commit, chk_join_nr() in
tools/testing/selftests/net/mptcp/mptcp_join.sh still only checks:

	count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinRejected")

Five subtests set this:

		join_syn_rej=1 \

They expect one SYN/ACK and MPJoinRejected == 1. With this change they
would see 0 for both. Nothing in the test checks MPJoinDisallowed yet.

The commit message already mentions this ("Note that the MPTCP Join
selftests need to be adapted ... See the next patch"). The next patch,
"selftests: mptcp: join: adapt to MPJ rejected earlier", adds a
join_disallowed parameter to chk_join_nr(). It checks
MPTcpExtMPJoinDisallowed and moves all five join_syn_rej=1 users to
join_disallowed=1. So this only affects bisecting the selftests.

Would it be worth folding the selftest change into this patch, so that
every commit in the series passes mptcp_join.sh? The split was
requested during the v4 review, so keeping it separate may be the
preferred trade-off.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1%40kernel.org
