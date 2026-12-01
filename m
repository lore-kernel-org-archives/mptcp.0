Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156046;
	b=YTkvQOWkDJczlYfF+Lis4RKQ/n+XgBu2yg3ic04SQzagxN0buiDzuXGQQVRYF3LIERq9
	 UWJhqpcpx4QXkAal3EmyOQEdUuvO2SBD0HLeYPcUPZOMjOEAt1XtJx64uUoOmewAUDW2t
	 0bUpPZcqEG4ePwgkRTT/cUl3SXBjTsdNkylO1SK5hf1OF7DCIRjzIACkxqxuP7ZVnkYZl
	 AlQriN5rYQ5XqX3dnj3RuzaMIAcFLyGO6k57kTSARD6NjEGzNYOzKCQucFwfZDAwCJX6+
	 qixa8o42hr/JD7RyDj+dmgFmR51TbPDX+akm/8W1jlg7VtiTV0apW5tPlQvhJGxh28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156046;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6dq9c3TnDPP+tjp2R6ELaGCyQjZ0PiKsQMMD3VlX9K8=;
	b=PfzLrbrW3hgB20c4AzI0yKu8B0YwU+iylP13YslZAxB+PzrjxfU438zYalr7BUt6+CtS
	 VuK5aZwo6yic2ucdxpfUpT85q/e1Tc/6RehAF3qYoULn5pEHygCKzCJScPZzLs+XYwDac
	 PP6wTQx3c6fZS32g6ZnjhWeK9hf2Ly9krCVx2e+1T4eJRG2MIrS03XVFrkU50/XblYFu4
	 2g9gu0m09rw43zo2hLOpdNyOo909ZanYYFsCx/SnHDIkqds0k3fwLFLrXyKxP7X15V/4p
	 XPyep1ZjR+wvdFlvkw7f1l8DPkXKtpOUQXhiLKtFb4H0OcVN3wj3k2sgLULRtk424oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFlVi3hF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43C5606A31A
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 20:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFlVi3hF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 555051F00A2A;
	Tue,  1 Dec 2026 20:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156046;
	bh=6dq9c3TnDPP+tjp2R6ELaGCyQjZ0PiKsQMMD3VlX9K8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WFlVi3hF5t/TfSntzif4qMU+BDS204A8Rj7b8jgHkLm7MlNGod5RECoF4JfP/GA6O
	 HhGY1N0tFAmVwbCiC+4aMt5F+yO6yM2uR/aLRPExyAe45QNm2/1oFALmh4KH7Sk8QN
	 L7uZjq7da1wjodQDZslxr+kE9E5mfpNBl6eA1Q67xTaVwVbOC3bj+hjh8PSZ/AygT2
	 VsdT3ARgo7cR4fsHGnCvrI6ohqtvMpiHFH5urtyya0X/0jEd9++u5q9vy+8w1jebDr
	 QzKdmSjwSLFZ1Jf5KdpTes04+JNTvvmoGkPpanlRn+Or4MFtL8fxAsK43+WQA6sXyU
	 UXwVNe5nBXJbg==
Subject:
 Re: [PATCH mptcp-next v12 1/7] mptcp: use local variable tp in sendmsg_frag
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, tanggeliang@kylinos.cn, kuba@kernel.org
Date: Tue, 01 Dec 2026 20:14:05 +0000
Message-ID: <179615604589.3143.4501670752460435050@kernel.org>
In-Reply-To: <5ea9abd443e8c9a73c094ce92610200f438a7a58.1796019473.git.tanggeliang@kylinos.cn>
References: <5ea9abd443e8c9a73c094ce92610200f438a7a58.1796019473.git.tanggeliang@kylinos.cn>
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

- [Low] The commit message for mptcp_sendmsg_frag() in
  net/mptcp/protocol.c says the new local 'tp' is used "throughout the…
- [Low] The commit author identity (Geliang Tang <geliang@kernel.org>)
  does not match the only Signed-off-by trailer (Geliang Tang…

--

mptcp: use local variable tp in sendmsg_frag

This patch adds a local tcp_sock pointer named tp in
mptcp_sendmsg_frag() and uses it in place of some of the repeated
tcp_sk(ssk) calls. It is meant as a readability cleanup with no
functional change.

> Suggested-by: Paolo Abeni <pabeni@redhat.com>
> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address (geliang@kernel.org) does not
match the only Signed-off-by address (tanggeliang@kylinos.cn).
checkpatch warns about this as a From:/Signed-off-by: email address
mismatch.

Could you add an in-body From: line with the kylinos.cn address, or sign
off with the kernel.org address instead?

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index b9c6e5a615c8b..58cb11b25253d 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1456,6 +1456,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
>  	u64 data_seq = dfrag->data_seq + info->sent;
>  	int offset = dfrag->offset + info->sent;
>  	struct mptcp_sock *msk = mptcp_sk(sk);
> +	struct tcp_sock *tp = tcp_sk(ssk);
>  	bool zero_window_probe = false;
>  	struct mptcp_ext *mpext = NULL;
>  	bool can_coalesce = false;

[ ... ]

> @@ -1590,7 +1591,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
>  	skb->truesize += copy;
>  	sk_wmem_queued_add(ssk, copy);
>  	sk_mem_charge(ssk, copy);
> -	WRITE_ONCE(tcp_sk(ssk)->write_seq, tcp_sk(ssk)->write_seq + copy);
> +	WRITE_ONCE(tp->write_seq, tp->write_seq + copy);

[Severity: Low]
This isn't a bug, but the commit message says tp is used "throughout the
function". Two open-coded tcp_sk(ssk) dereferences are still left in
mptcp_sendmsg_frag().

The middlebox fallback check still has:

	if (unlikely(before64(data_seq, msk->snd_nxt) &&
		     !test_bit(MPTCP_JOINED, &msk->flags) &&
		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {

A few lines below this hunk, the same write_seq field is still read
through tcp_sk(ssk):

	if (unlikely(before64(data_seq, msk->snd_nxt))) {
		mptcp_subflow_ctx(ssk)->old_data_end = tcp_sk(ssk)->write_seq;
		mptcp_subflow_ctx(ssk)->old_data_pending = 1;
	}

So tp->write_seq and tcp_sk(ssk)->write_seq now appear next to each
other. The later patches in the series do not convert these two sites
either.

Should these two sites use tp as well, or should the commit message be
reworded?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796019473.git.tanggeliang%40kylinos.cn
