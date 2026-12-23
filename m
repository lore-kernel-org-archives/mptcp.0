Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013639;
	b=JrLQc5VNV92d8DkAQwdjNw1VUnm9H73nKP3Kj0DullpRngtVSHbfGJ7YpjAarilsBqe+
	 jCLOV95aCh+8peYTTxZmyd81Vb+RBkiqUJ/RykYL1q5cX8CbEikaiSdRM+C3jiosPOQdD
	 aAIjQky3hAeXalbgWzYPDZP0k049yPcRmk7zBoLDm40CPRBa1Ubct/YKvH7Q4AK9fCof5
	 Rj6aIsBBjp8TVE+Gs4LNcFI1eP0Ms5zRAGwfrBvK/zjx0g/KZ/3wPf6U6uSXicUW+maGW
	 4LC3cbkCPirpDFSdzBzJZWy5F/O6p9ndcbcNXNwv9rNZ3chhAroz6vBNK+qBM5kEcTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013639;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=db0j84EZD1Dp4H00L3pDmy5wbGtYaG/Tr+VKiQgXVV0=;
	b=Qe5RQABcITUjnIlaoxbOF3NcWi7mBw/TVJfExbTti1o6TclzUst20+lMGszbd5rJyfGA
	 57PcfMuABRCPd3D51q8DZk2fLtiBDFSAJWrqb48CXZgOxqevVSzQshK4Ybj3xOSb/Bmqt
	 a3K0F/4t995sT8NuMvMOzcCgBWczeNZb3VbKHnjjUlmdLbV4zmOe0EwAUnVAcVSSWuTem
	 MYiWPHDxIPrRSvG/tXoknvfve9n70QJDJFWgfvdGG7r3FDMeDqdPN0TKVvgw/cstwJhUH
	 HXBjSgOS0CcBTyaOheT3GPeR8GGihj03uBSXR/IRM1DznIfVqNPO00q3UP5LnFb6ENw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Paq/bGMq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E88B606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 08:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Paq/bGMq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613EB1F000D9;
	Wed, 23 Dec 2026 08:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013638;
	bh=db0j84EZD1Dp4H00L3pDmy5wbGtYaG/Tr+VKiQgXVV0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Paq/bGMqEVZtZzL6fqgZG2E7Fa1KrVl+69+XJZzZzPtfqfdzETMDunf4dNcjz+jen
	 iW48qn0iLbbIVN4/gCfUSjjInm+srb35dzGkDXfS5I8CIXVhBnLCgzcH37Ve4JLMHk
	 SXkrL7EGFDfmTJsFboEbWqg85S8rTUwri41r6ff6JwoEncwy8VLb5tLTIWnab+z6vV
	 BCTJwd46gIQquC7zSD63kLk6iWJlFheH8odzKEVVKzzf8E0h1eiywn7usvkkBE/XzA
	 cfaJ9+IUQT46YTaNNq4b2euqUxD/Hwe01uepZGguEH4fCze0V2KKQO89KNABk6VcN9
	 /KX1vGYh6u92Q==
Subject: Re: [PATCH mptcp-net mptcp-next v6 1/8] mptcp: pm: kernel: no endp
 used before fully estab
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Wed, 23 Dec 2026 08:13:57 +0000
Message-ID: <179801363788.3131.447679362864816398@kernel.org>
In-Reply-To: <20261221-mptcp-reset-mpj-early-v6-1-da404548d8e1@kernel.org>
References: <20261221-mptcp-reset-mpj-early-v6-1-da404548d8e1@kernel.org>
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

- [Low] In mptcp_pm_nl_add_addr_received() (net/mptcp/pm_kernel.c), the
  new `if (!mptcp_is_fully_established(sk)) return;` sits before…

--

mptcp: pm: kernel: no endp used before fully estab

This patch makes the in-kernel PM stop processing a received ADD_ADDR
once the echo has been sent, if the msk is not fully established yet or
is half-closed. The goal is to avoid marking 'subflow' or 'laminar'
endpoints as used when no subflows can be created.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 47c6ccb0a29e4..1a323659bb8a7 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -675,6 +675,11 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
>  	remote = msk->pm.remote;
>  	mptcp_pm_announce_addr(msk, &remote, true);
>  	mptcp_pm_addr_send_ack(msk);
> +
> +	/* No subflows can be created: don't mark endpoints as used */
> +	if (!mptcp_is_fully_established(sk))
> +		return;
> +
>  	mptcp_mpc_endpoint_setup(msk);

[Severity: Low]
Should mptcp_mpc_endpoint_setup() be called before this new check rather
than after it?

mptcp_mpc_endpoint_setup() does the lazy accounting for the initial
subflow, which already exists. It sets msk->mpc_endpoint_id, clears the
MPC endpoint ID in id_avail_bitmap, and sends MP_PRIO when the MPC
endpoint has the backup flag:

net/mptcp/pm_kernel.c:mptcp_mpc_endpoint_setup() {
    ...
	if (entry) {
		__clear_bit(entry->addr.id, msk->pm.id_avail_bitmap);
		msk->mpc_endpoint_id = entry->addr.id;
		backup = !!(entry->flags & MPTCP_PM_ADDR_FLAG_BACKUP);
	}
    ...
	if (backup)
		mptcp_pm_send_ack(msk, subflow, true, backup);
    ...
}

This doesn't look like marking endpoints as used for subflows that can't
be created, which is what the new comment describes.

The other caller keeps the setup ahead of the same check:

net/mptcp/pm_kernel.c:mptcp_pm_create_subflow_or_signal_addr() {
    ...
	mptcp_mpc_endpoint_setup(msk);
	if (!mptcp_is_fully_established(sk))
		return;
    ...
}

so the two callers now behave differently.

This matters when pm->work_pending is false. mptcp_pm_kernel_init() only
sets it when there are 'subflow' endpoints (with subflows allowed) or
'signal' endpoints. Laminar-only, backup-only or flagless endpoints don't
count towards that.

With limit_add_addr_accepted > 0, accept_addr can still be true. In that
case mptcp_pm_fully_established() never schedules MPTCP_PM_ESTABLISHED,
so mptcp_pm_nl_add_addr_received() is the only automatic path into
mptcp_mpc_endpoint_setup().

Suppose the peer's only ADD_ADDR arrives out of order before full
establishment, as the commit message describes, or on a half-closed msk.
The echo is still sent, so the peer won't retransmit, and nothing later
runs the setup.

In that case, wouldn't the backup MPC endpoint never get its MP_PRIO,
mpc_endpoint_id stay 0, and the MPC endpoint ID stay set in
id_avail_bitmap? Before this patch, the same path did that accounting.

Would moving mptcp_mpc_endpoint_setup() above the new
mptcp_is_fully_established() check, as in
mptcp_pm_create_subflow_or_signal_addr(), keep the intended fix without
this side effect?

>  
>  	if (has_subflow_daddr(msk, &remote))

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1%40kernel.org
