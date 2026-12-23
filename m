Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013641;
	b=xQugLPYfSfvoXr+C8kR2Uk12rGTgsCgZ5/kljuPMQKapnWp9cqkV5+gOJUL5Gze2UGRW
	 N4AR65hO2cUsrRLA4hi4eyzThbzA6hDrZALx1D++WJsWNl7l7YZxkeVypwgvwtznBdFAo
	 3HXECzjhySjh2WzT46e2DLhYekTydVttfzg2CpAKSeUJA+wGNRKEauASFndbRGK40zGUV
	 wVxT1MYa0c7PLtGla5JqK2mp1JC8RjCFAl4N618i3LNUPWLWOLUaFeIoQAa3CjmpKCizX
	 /z2ypobkvTAkS76Mpj0YqdY3c8pK1xCJYGoo71PUKgYNUfHyjdnNbRAsrihOS9BPmCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013641;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=86tTyqLYkQ8kJVY32zRu++NPWmATFt1ls67RMH551Qc=;
	b=DoW8YqRsEtroinIPIbUC579WfC3HTVgX29ERRG4N2yE8amQgdffdBSpggKkTHQE82B2x
	 GdLhElhwppe1wGXeG2JqP4EtqdTBMEx6xUN1aGSPafYDBqNbo6PFUFZRjZQ578/d0nvrh
	 57naVplthdBBAtgiL9tIwrv9QrxZ0Z0BHyBdXWRcnNX34/NzfO1QwGyG8FngOTrIEwlxA
	 pPR9u/Qlt7MNffKt8GfhHp3kot3vSZNYNUQBXT8cRIfyYDWOe29LyJldx41HgWcohuo4w
	 JDp2QjzK/MKfqsMgtmHQX6Mnc3fY2DRVuSe4gha+RhON1qPLNrDulPd+OtgCLrqL+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajoJpU5f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA66606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 08:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajoJpU5f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513C71F000DD;
	Wed, 23 Dec 2026 08:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013641;
	bh=86tTyqLYkQ8kJVY32zRu++NPWmATFt1ls67RMH551Qc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ajoJpU5fVlOiw4Vhe9vF1VE8UyG2O1t8PPVsE9MvaLnuCx+WJ/C7dC/mVsjnbn/V0
	 6o20PfC0vl125x4UITvn7eSB4Lg90I7lQujr6OoDa6J8d0oPXIn1XfRi/W0hnUN201
	 oW3hgqwWaJnojwb4HsX8z5Zkk8X2N/RrHXQr0xcOtmF0hNxahfqw+R9kdFXNMngbv0
	 9UJP4asgsyYl5pITUrlk1H4Fl9xchKzDUeWmgl7ymKRU/dxndh6kS+kTtrPeb8chLF
	 NOTvkc0l4WSmf7s/T/dYwNPkQbDyBcyDCa11rh4mkoSqTCDtd/a2W8rqfyzXSavDmQ
	 6aIKf67oYCeEg==
Subject: Re: [PATCH mptcp-next v6 7/8] mptcp: pm: kernel: no RM_ADDR after a
 disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Wed, 23 Dec 2026 08:14:00 +0000
Message-ID: <179801364086.3131.7313692541773841644@kernel.org>
In-Reply-To: <20261221-mptcp-reset-mpj-early-v6-7-da404548d8e1@kernel.org>
References: <20261221-mptcp-reset-mpj-early-v6-7-da404548d8e1@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In mptcp_nl_remove_id_zero_address() (net/mptcp/pm_kernel.c),
  the new check after lock_sock() only re-reads msk->fully_established.

--

mptcp: pm: kernel: no RM_ADDR after a disconnect

This patch adds a second check of msk->fully_established after
lock_sock() in mptcp_nl_remove_subflow_and_signal_addr() and
mptcp_nl_remove_id_zero_address(). The aim is to stop an RM_ADDR from
being queued on a connection that was disconnected while the in-kernel
PM waited for the msk lock. Such an RM_ADDR would otherwise go out on
the next connection if the socket is reused.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 2d430f89a2f71..caed4bcdfc3cb 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c

[ ... ]

> @@ -1169,6 +1174,10 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
>  			goto next;
>  
>  		lock_sock(sk);
> +		/* disconnected in the meantime: not for the next connection */
> +		if (!READ_ONCE(msk->fully_established))
> +			goto unlock;
> +

[Severity: High]
Can this check tell the old connection apart from the next one on the
same msk? fully_established is false only between the disconnect and
the point where the next connection becomes fully established.

Before taking the lock, mptcp_nl_remove_id_zero_address() decides based
on:

	if (list_empty(&msk->conn_list) ||
	    !READ_ONCE(msk->fully_established) ||
	    !mptcp_pm_is_kernel(msk))
		goto next;

	mptcp_local_address((struct sock_common *)msk, &msk_local);
	if (!mptcp_addresses_equal(&msk_local, addr, addr->port))
		goto next;

The conn_list, PM type and local address checks are not repeated after
lock_sock(). Consider this sequence:

PM thread (mptcp_pm_nl_del_addr_doit)
  mptcp_nl_remove_id_zero_address()
    lockless checks pass, msk_local computed
    preempted, or waiting in lock_sock()

Application
  connect(AF_UNSPEC)
    mptcp_disconnect()
      WRITE_ONCE(msk->fully_established, false);
      mptcp_pm_data_reset(msk);
  connect() again, possibly from another source address
    mptcp_connect()
      mptcp_copy_inaddrs(sk, ssk);

Subflow RX path, under mptcp_data_lock only
  check_fully_established()
    __mptcp_subflow_fully_established()
      WRITE_ONCE(msk->fully_established, true);

PM thread
  gets the msk lock, the new check passes
    anno_addr = msk_local;              <- stale
    mptcp_pm_remove_addr(msk, &list);   <- RM_ADDR id 0
    mptcp_pm_rm_subflow(msk, &list);    <- closes the ID 0 subflow

Would this queue RM_ADDR id 0 and close the initial subflow of the new
connection, even when that connection does not use the removed address?
That is the same failure the commit message describes.

Would it help to save msk->token (or a generation counter) before
lock_sock() and compare it afterwards? Another option is to repeat the
conn_list, PM type and local address checks under the lock.

In mptcp_nl_remove_subflow_and_signal_addr(), the address match is
already done under the lock via mptcp_pm_has_subflow_saddr(), so only
the !mptcp_pm_is_kernel() pre-check can go stale there. On disconnect,
mptcp_pm_data_reset() reads pm_type again from the netns sysctl. That
case only matters if net.mptcp.pm_type changes between the two
connections.

The later patch in this series, "mptcp: pm: kernel: avoid
mptcp_pm_is_userspace checks", does not seem to change this.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1%40kernel.org
