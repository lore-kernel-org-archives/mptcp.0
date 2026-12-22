Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902191;
	b=MbGWVJ3HbWnQ6qEE+3NBLDWH5rPV/TzVXJIIN1dagHFwWgwz3MIOefP6yjTkFqBDLTNe
	 4PuIdWsNe0rbBE6a9A7EQ8H8SaVhnKMPK6X6TxPvR954y/5XXDkKHJ6zmszJzy06LCsqR
	 +25bv6LJZI2M1jb+R9LRPjHmUeVjGuZgjNka7Ry79Pvk+W2zCh4MdoqJfwoi3aGuecbPu
	 P/2rvpyKdQs7qpbqPiRKuJ7kJeFTclRoAouCFDuyX8XOG912bAEsZE1IcPazJWsRTeMVY
	 7eWn8Xky+dh+hU00SZkgVmStpHlNC6Khen0pYJG7LnyGSk/eSvOzkCovGvHo6Kb04JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902191;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oLt1wDtj7JRr+M14gaCHfj45CTshDTrhVO6J/eBGS0U=;
	b=vKqWuOk3pEVGAOg5f7wRj18MSleFf9f591Sp4Fbrxq5e21WOFId4OUSCNSPcewLQj6uB
	 afQlm9x/7HY45kKjymBWehInraRKzjOPS4W49JMH71aYDgrWXsJNIVMQ3rWOJnyFMgEmW
	 RaBRml2Q2uFzzvexgUDiRNMZOE5nn3uFs4fV0L4coePHNUv7sY2yGmmDTqn9pWPhwiqf7
	 03vX0JALpTNNB8pirlUDk/gAkpg336c+huxW3TC550e5ViIqaweMKwganbNY4b8iSCo0O
	 4aluICOC5g8gce5YdLBKf6ZVJp2b9I4sS7+zWcvNoGpFysP5DMNkIxx5Uwgm2W9g3+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Iqe6m/7F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FD1606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 01:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iqe6m/7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 731851F000DA;
	Tue, 22 Dec 2026 01:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797902190;
	bh=oLt1wDtj7JRr+M14gaCHfj45CTshDTrhVO6J/eBGS0U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Iqe6m/7FNU3gbAZjHR4sM553nsPHJ5Wp8MXqMQ7z9RPnLE1c4jOUGf2bhJaRMcP+x
	 JWhOS20eiPQxsxiLnxhupjrKe0LheI19l3XXpgv5U+II04g5/76JvKi5VfM53687TU
	 boO8HDtuGx5XVI0C//swxiDY9w+aS+C6RhW28zY3d6N24IclXK4M2SR4DTSQDFHHw/
	 EQzm3XRK195vDcHkZan6y72W8N6ur8XeVzQ0yudRjIkMazIbVqO6wrQMSjgXnUVujz
	 anKKLR8Tld/gWL1FyeURxNQ7QY0fv/CVsFr1htBEA7DFQ5RdDIv0qqi9XlLHfqWAQt
	 lTdmChTLVHkfA==
Subject: Re: [PATCH mptcp-next v5 3/7] mptcp: reject MP_JOIN earlier
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Tue, 22 Dec 2026 01:16:30 +0000
Message-ID: <179790219000.3131.270981075755489405@kernel.org>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-3-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-3-cfe29618da22@kernel.org>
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

- [Low] At this commit, tools/testing/selftests/net/mptcp/mptcp_join.sh
  still expects late rejection: MPTcpExtMPJoinRejected == join_syn_rej…

--

mptcp: reject MP_JOIN earlier

This commit moves the mptcp_can_accept_new_subflow() check into
subflow_token_join_request(), so a SYN + MP_JOIN is rejected before the
SYN/ACK is sent. Early rejections are counted in a new MPJoinDisallowed
MIB counter. MPJoinRejected is now only used for joins rejected after the
SYN/ACK.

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
Will mptcp_join.sh fail if someone bisects to this commit?

At this commit, chk_join_nr() in
tools/testing/selftests/net/mptcp/mptcp_join.sh still expects the old
late rejection behaviour:

    count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinRejected")

It compares that counter with join_syn_rej, and it also expects a
SYN/ACK + MP_JOIN to be received. That applies to the "limited by
server", "w cookies" and userspace PM subtests.

With this change, those joins are rejected at SYN time in
subflow_token_join_request() and are counted in MPJoinDisallowed. No
SYN/ACK is sent, so those subtests would fail at this intermediate
commit.

The commit message says the next patch, "selftests: mptcp: join: adapt
to MPJ rejected earlier", fixes this. At the end of the series,
chk_join_nr() takes a disallowed count, checks
MPTcpExtMPJoinDisallowed, and falls back to MPJoinRejected on older
kernels. So the final state is fine.

Would it be worth squashing the two patches, or reordering them, so the
selftests pass at every commit in the series?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22%40kernel.org
