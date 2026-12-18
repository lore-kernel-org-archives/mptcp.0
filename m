Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555450;
	b=BTjaZ9w5LiHAriEBzQI7gxtaZrlwuiFFYV1lAzz3QAjDJ9XS2jWTQjMlyqLj3Ss6dnCb
	 k7TuoQGT4+r86lD8A7ND3CWQxd1lwwwW5/ZvLD3YzktAohMPiB8OUQc4o3upXygNe4ePX
	 581q1vuOzhxPq3a/5JgFf5wN3X59f8C1vPiNRfNv8finIg9ZAdpfr+6G0tVOV5K5JBUdF
	 JwtXPGgk+B9PfDlAKuLrOr2ue1ife7YD2HVd46jEmtFjL6KRpzwoUAbbapgO/uyiJCxR5
	 q4Vb8es14eSPd6U6oCJGT4IGEWmyasq5rKa4hT5v11zHh6Dthk8ENaijzZ39tBb+lzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555450;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4yvGs/tjpF1d5iMhS+UuO4do9c4gsd+EaYicdlNFkdM=;
	b=Eahy7oQ9ZRLcqHW9mKuEGRi8gl2xae2DSkbg2lFIzelf2VtXXywTVSYrc1Pks+xoD0TM
	 ngzD+yjafRr6gzfd2cM1uCXiDu5yB3FeKmWm5f+UIn2ALV5GKn3j4tOPfOKNeMMyiwPnQ
	 hcQQbSUVWv81/d85Lg57wyChmZ9m5+Rp0JC2T2RQVW7kUlaii3Br6q/OaFRxH0vJKFy0N
	 SLCSAi5uFQs5BaySaYpM3+oyJSrMEwf/jpPt6tPHa9qPvqPN1ZSfCrw/eQc5TKLRzT77T
	 iifnc16sDQAA/3NlLvgJj4UlosamNb/4izpGCc7AQkkvuJMnnqgYCRYGIFYl6wh0DkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojKrEsmm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD3B606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 00:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojKrEsmm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 485641F008B4;
	Fri, 18 Dec 2026 00:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555450;
	bh=4yvGs/tjpF1d5iMhS+UuO4do9c4gsd+EaYicdlNFkdM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ojKrEsmmGBUGQHdmBIuxxH9jrTC4jtJUYcmMxcSw7usRiUNCC2Aj6bQ+rv/JT1CmP
	 i871pIcyqY749ATI0bhQdG0KuS3sftjHHyHQdvP4iBVCfVPYGuPW9mviRHCiSrnseB
	 tBIv93JOi2vfCu0W1QsaUtx+wP1uQCofdcbwxz/H5rRs553Xwq1ajxlvabRnqCm1+r
	 84B5NoWqkcPw9nk2/S4huLwQlxxpSjahp39Rx9AucMqKsvnV5exIC8w9a9zV0Tk/X9
	 tMyQSblnU0iyRaF/MlV7AN7/96e6IfvgCqzKb0bjmDtfZ4RUEZDZFu7iU9Gri9HitM
	 KkQ0w64YOoFUA==
Subject: Re: [PATCH mptcp-next mptcp-net v5 10/12] mptcp: pm: userspace: drop
 delete_local_addr helper
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 00:57:29 +0000
Message-ID: <179755544986.3145.7555923970306065395@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-10-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-10-df1a58dd66f9@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp: missing local address rollback on failed subflow
  creation
- [Low] The commit "mptcp: pm: userspace: drop delete_local_addr helper"
  has a `Closes:` trailer for a bug report but no `Fixes:` tag, even…

--

mptcp: pm: userspace: drop delete_local_addr helper

This patch removes mptcp_userspace_pm_delete_local_addr(). With the
userspace PM, local address entries are now kept when a subflow is created
with an error or destroyed. They are only removed by MPTCP_PM_CMD_REMOVE.
mptcp_pm_nl_remove_doit() now also decrements local_addr_used for every
entry except the initial ID0 entry.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/403

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 1e20d3b1faab7..134588b38481f 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -325,6 +297,8 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
>  	}
>  
>  	list_del_rcu(&match->list);
> +	if (!is_init_id0(match))
> +		msk->pm.local_addr_used--;
>  	spin_unlock_bh(&msk->pm.lock);

[Severity: Medium]
Does the error path here still need to undo what
mptcp_userspace_pm_append_new_local_addr() did a few lines above?

mptcp_pm_nl_subflow_create_doit() adds the local address before it
calls __mptcp_subflow_connect(). If the (id, address) pair is not in
the list yet, the append helper does three things:

- allocates a new entry with sock_kmemdup(), charging sk_omem_alloc;
- links it on userspace_pm_local_addr_list;
- increments msk->pm.local_addr_used.

__mptcp_subflow_connect() can then fail, for example with -ENOTCONN
before the connection is fully established, or with -EADDRNOTAVAIL
or -EADDRINUSE from kernel_bind(). On failure it only rolls back
extra_subflows via mptcp_pm_close_subflow(). After this patch,
nothing removes the new entry.

The commit message does not cover this case. No subflow was created
and no MP_JOIN was sent with this ID, so there is nothing to send
RM_ADDR for. The leftover entry then:

- stays allocated and charged to sk_omem_alloc until userspace sends
  MPTCP_PM_CMD_REMOVE for a command that failed, or the socket is
  closed;
- keeps mptcpi_local_addr_used one higher in MPTCP_INFO;
- shows up in MPTCP_PM_CMD_GET_ADDR and in dump output;
- makes a retry fail with -EINVAL ("did not match address and id")
  if it uses the same ID with a corrected address, or the same
  address with another ID.

The -EADDRNOTAVAIL case is easy to hit. mptcp_join.sh already
exercises it with an unconfigured local IP.

There is a related ID 0 case. mptcp_connect() publishes the token
before mptcp_finish_connect() calls mptcp_pm_userspace_created(). A
SUBFLOW_CREATE with id 0 sent in that window fails with -ENOTCONN,
and the id 0 entry stays in the list. mptcp_pm_userspace_created()
then appends its own id 0 entry without checking, so the list has
two id 0 entries. The old helper already skipped is_init_id0()
entries, so this part is not new, but the same fix could cover it.

The old helper was not correct either. It could delete an entry that
an earlier ANNOUNCE or another subflow had added. So the rollback
should probably happen only when the append helper actually created
the entry. Would it work for
mptcp_userspace_pm_append_new_local_addr() to tell the caller
whether it inserted a new entry, so that the entry is removed on
connect failure only in that case? Or would you prefer to wait until
the connect succeeds before adding the entry to the list?

[Severity: Low]
The code here looks correct, but should this patch have a Fixes: tag?

This decrement seems to fix a counter leak that goes back to commit
77e4b94a3de6 ("mptcp: update userspace pm infos"). That commit added the
increment in mptcp_userspace_pm_append_new_local_addr(). The matching
decrement went only into mptcp_userspace_pm_delete_local_addr(), and
mptcp_pm_nl_remove_doit() never called that helper.

In kernels without this patch, each MPTCP_PM_CMD_ANNOUNCE or SUBFLOW_CREATE
followed by MPTCP_PM_CMD_REMOVE leaves local_addr_used one higher. The u8
counter is exposed to userspace in mptcp_diag_fill_info():

    info->mptcpi_local_addr_used = READ_ONCE(msk->pm.local_addr_used);

So the counter keeps going up and can wrap.

The patch fixes a second issue that users can see. Before it, a
SUBFLOW_DESTROY, or a failed SUBFLOW_CREATE that reused an announced
address, deleted the announced entry. A later MPTCP_PM_CMD_REMOVE for that
ID then failed with "address with id N not found", and RM_ADDR was never
sent to the peer.

The sibling patch "mptcp: pm: userspace: ID0 is not part of
local_addr_used" cites 77e4b94a3de6 for the same counter. Without a tag on
this patch, a stable backport could take the sibling patch and still leave
the counter drifting on the remove path.

If the tag was left off because entries are now kept until REMOVE, could
the local_addr_used decrement in mptcp_pm_nl_remove_doit() go into its own
patch with "Fixes: 77e4b94a3de6"?

>  
>  	mptcp_userspace_pm_remove_addr_entry(msk, match);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9%40kernel.org
