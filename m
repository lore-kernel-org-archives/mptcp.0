Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675157;
	b=ppqdsSbd2rmrnbpkxzFOtY4uLscoC0psxJDlSvNLEhez274hovfwuIMLJjNR7OTn9kB8
	 884l91BeFblieBhalJhz6Z3qNxqZC2tgLqI09lBBkNqTeZSoXJORHZIsmw03E2uz7yivg
	 HKQGlOR1QhKC60PhyDVQSow0YF/A0+2WmacgjS+cA1aB/IleS1w2rSYA6a8A5liMW4FRG
	 0rJsOObi5ssXUSQGIzBjn/GmHF36fsE5w3VUQAh6Gs7+h59uf7CH71s+EHh4ll90Xgdzt
	 edu5ZSNhJj1RFqd2OXCHh8mvpyM2ENX50MnqAX0hsLLnakGhUpxXoTuPEq88D7K9CnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675157;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nl24CfEsKIsNLqIq5ZOFg2CzljTm+QVCLEhvLddQYXI=;
	b=ziQnskkSAUL9LAioRByfFj+BbasFvsQZQAQlyVU1jowT885zkHWyY496cPcXctHjUVmG
	 Z0izEB20BBAD3+HPQmZrWvyE84mOmIwSLgytvLTXxM4Ip1QGUf6GEHYUHPRrZj6OAuoZ2
	 Rmo+aUSPT3n9v8OkPwp0xhiZpLiLYqhTc+nT5jXPsbBT/PsZdzu6CJ25Vk8qW+yo/jU8A
	 GQQ9c23msplYRwskzyGlb4Wi11tkR9dDX0oIE5ucYNA1/TmumVzt5OiZfodjetjyvpOEy
	 +1QRGazd93QcFOAKIRd72sDP5zf2OAL1I2fuLnhlrx+lPs/gsdfrC/ARrPFKXTd8umw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GX4GIee4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908BB606A693;
	Wed, 30 Dec 2026 23:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GX4GIee4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843CD1F000DA;
	Wed, 30 Dec 2026 23:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798675157;
	bh=nl24CfEsKIsNLqIq5ZOFg2CzljTm+QVCLEhvLddQYXI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GX4GIee4VwVV5KP7FCrZktHmRH/HUmQ6wjxI+TfYIWq+rPVNuKPmcM5m6mqdZDv5c
	 TFZKt9kcg+/Gwno/D50aM6aCUr/ELcwonj1hbQD2c+ELm/TmXU1o05fG4/KIWmvYTs
	 mmTwkmS6GDEORKogGQMHDA1godkJ6T1UvAbLMuK5SAm4lALcR8f0xj598gbUw/nrrx
	 dDIoLCCU3uMvvdndYHrNLYS5vjFd/qFKwlcO+4KXOkCT9+PCxkmf36hjBHR3Gdt49o
	 YP5pLOBXQ2KsUYdrVrc8CoB6QM+9XF/KafKZfo3MU8DIfz+dJOFK3xUElHWLLHpK+n
	 HBKiG0UX1WsJg==
Subject: Re: [PATCH net 09/11] mptcp: pm: userspace: don't set accept_subflow
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, cuitao@kylinos.cn, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 23:59:16 +0000
Message-ID: <179867515613.2435140.1794032751400865984@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-9-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-9-ab56669a26ee@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

Unanswered issues:
- [Medium] accept_subflow can still be set to true on a userspace-PM msk
  after this patch, through a narrow race between a refused MP_JOIN and…

--

mptcp: pm: userspace: don't set accept_subflow

This commit stops __mptcp_pm_close_subflow() from setting accept_subflow when
the userspace PM is used, by adding an mptcp_pm_is_kernel() check. Previously,
a failed subflow creation via Netlink could set it, and with SYN cookies and
no listening daemon, later MP_JOIN requests got a SYN-ACK and were only
refused at the third ACK.

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 64a186438c620..724dd670bbeb2 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -1296,7 +1296,8 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
>  static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
>  {
>  	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
> -	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
> +	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
> +	    mptcp_pm_is_kernel(msk))
>  		WRITE_ONCE(msk->pm.accept_subflow, true);

[Severity: Medium]
Can accept_subflow still be set to true on a userspace PM msk if a refused
MP_JOIN races with a disconnect?

The new mptcp_pm_is_kernel() check in __mptcp_pm_close_subflow() relies on
pm_type being stable under pm->lock, but mptcp_pm_data_reset() rewrites it
without taking that lock:

net/mptcp/pm.c:mptcp_pm_data_reset() {
	...
	memset(&pm->reset, 0, sizeof(pm->reset));
	pm->rm_list_tx.nr = 0;
	pm->rm_list_rx.nr = 0;
	WRITE_ONCE(pm->pm_type, pm_type);

	if (pm_type == MPTCP_PM_TYPE_KERNEL) {
		...
		WRITE_ONCE(pm->accept_subflow, subflows_allowed);
	...
}

MPTCP_PM_TYPE_KERNEL is 0, so between the memset() and the WRITE_ONCE() a
userspace PM msk looks like an in-kernel PM one.

mptcp_finish_join() can call mptcp_pm_close_subflow() after
mptcp_data_unlock(), without owning the msk socket lock. If the join is
refused because mptcp_disconnect() has already moved the msk out of
TCP_ESTABLISHED, could this happen?

CPU1                                  CPU2
mptcp_disconnect()                    mptcp_finish_join()
                                        mptcp_pm_close_subflow()
                                          spin_lock_bh(&msk->pm.lock)
                                          --msk->pm.extra_subflows
  mptcp_pm_data_reset()
    memset(&pm->reset, 0, ...)
                                          mptcp_pm_is_kernel() is true
                                          accept_subflow = true
    WRITE_ONCE(pm->pm_type, pm_type)

With the userspace PM, the reset doesn't write accept_subflow again after the
memset(), so the stale value would stay on the msk if the socket is reused.

Once that msk is fully established again, mptcp_can_accept_new_subflow() would
return true without a listening daemon:

net/mptcp/subflow.c:mptcp_can_accept_new_subflow() {
	return mptcp_is_fully_established((void *)msk) &&
		((mptcp_pm_is_userspace(msk) &&
		  mptcp_userspace_pm_active(msk)) ||
		 READ_ONCE(msk->pm.accept_subflow));
}

With SYN cookies, that looks like the same symptom as in the commit message: a
SYN-ACK is sent, and the join is only refused at the third ACK.

The Netlink creation failure from the commit message does look fixed, as
__mptcp_subflow_connect() and mptcp_disconnect() both run under the msk socket
lock. The race above was found by code inspection and was not reproduced.

The unlocked reset is older than this patch, and the note below the "---" line
says that "mptcp: pm: take pm->lock in mptcp_pm_data_reset()" will be sent to
net-next later. Since this patch is tagged for stable, would it make sense to
have that locking change backported as well, so that stable trees don't keep
this gap?

>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee%40kernel.org
