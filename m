Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998921;
	b=jT/O2mkqQEkwSL2MrOuIJOYNTA4eRE/xeeseaLdkO1LtZ+zDb6D23vDVZxj2Y/ZfMa5R
	 KOMXFOnwhHyNUs27rJasrZmoicgTM8HOUYTPIW5JIpPr2jDZI5jt+fNbWfRZ4KS9k+CY/
	 y+/gLqQuCzw7nmKt0xDT0EVfOTQLIpZv37i0GSA/XZSxnJZLKmstS9BHjqjpwERVoIhiS
	 9bri0VUOOAYvrRQwcv1YfFIlj0rsr24w5psOxeW8ercQzAoMISHeCh45WNY4NVSFejbL1
	 kxgB++uDcgAQpcE42a/LtFyQ2ym49BKNpdADW1zijgWASh9ak56DUibcFmp0w7nz7WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998921;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eicvglWHB19T76fE6H6R563IZD+k/VyDA4kXhiAw+mE=;
	b=0nqFmrMzVHnt3L9tGsgLYCJD4H9aCpYuUZcK9g3H41whhTdXzVes6G/UelbpdeBbuIqd
	 dH+Jzz2WNbFmbYBvlvEwH8SIH+G/RakN54uNHJvAn+21HwDewrq0OWB13tYQWfCSZXTu+
	 pUnb0sOiNYdRgoJm2H8prlDuIm1cvSjzDiKG1V8+Wzy5Q3VVhyzxQd1VtS7hPWkvXYePF
	 eDdGWrH8ZySKiO4LhDVyDzJuJ4FuHzYNy3DKwWxkNS5jrJekxV8TDQfbzfQ0Yu51ilnOr
	 xtngjrFalGdJ53ld55oQ6A3XWHJt7CPpg3kIr8x3W7uoS5zi6eE1yshvfgE9OvSEYUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFGbbkWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A896D606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 04:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFGbbkWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 443D21F000DA;
	Wed, 23 Dec 2026 04:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998921;
	bh=eicvglWHB19T76fE6H6R563IZD+k/VyDA4kXhiAw+mE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SFGbbkWy8kumzwmxIArqWt6g2z0WZmJP8eJxDitZBe61XAPZyacyWNS5lrRJxP72T
	 nxP+k3Z5ATKBrYvjScQCJtpaeJwDpeCmcxTrZSy4vWk631mduq8g138QIU2Y2VinEd
	 uttkVlABpEG2Avf7BZ02JnoTfkRJ+Wrhd7mbD4mxYlaaPl+fru4rTQpRyGSeth0n8I
	 btFM1UfdEdaayOpVegFxz0fqStbl8b++QDRjETZA6vlc7i49mkX6Zst7tcvxVa1J5l
	 wijGNbDd/AZN4kkcfqd5TnnbV3vVc2j37LKAyE02trPAFDbL9Pw+CWEQjngInymdS7
	 5J1ZVqo1AP8FQ==
Subject: Re: [PATCH mptcp-next mptcp-net v7 13/15] mptcp: pm: userspace: keep
 addr on subflow destroy
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Wed, 23 Dec 2026 04:08:40 +0000
Message-ID: <179799892081.3131.14301499578279882951@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-13-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-13-afe925038cce@kernel.org>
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

- [Medium] The patch removes the `is_init_id0()` early return from
  `mptcp_userspace_pm_delete_local_addr()` (net/mptcp/pm_userspace.c).

--

mptcp: pm: userspace: keep addr on subflow destroy

With the userspace PM, this patch stops removing the local address entry
when a subflow is destroyed with MPTCP_PM_CMD_SUBFLOW_DESTROY. Entries are
now removed only on MPTCP_PM_CMD_REMOVE, so a RM_ADDR can still be sent
later. mptcp_userspace_pm_delete_local_addr() is now only used on the
subflow create error path, and it drops the special case for the initial
ID0 entry.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/403

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 0abf85835771d..13296dd196aaf 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -135,16 +133,10 @@ static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
>  	if (!entry)
>  		return -EINVAL;
>  
> -	/* Linked to the initial subflow: only removed with RM_ADDR */
> -	if (is_init_id0(entry))
> -		return 0;
> -
> -	/* TODO: a refcount is needed because the entry can
> -	 * be used multiple times (e.g. fullmesh mode).
> -	 */
>  	list_del_rcu(&entry->list);
> +	if (!is_init_id0(entry))
> +		msk->pm.local_addr_used--;
>  	sock_kfree_s(sk, entry, sizeof(*entry));

[Severity: Medium]
Can removing the is_init_id0() early return free the only ID0 entry of a
connection?

The one remaining caller is the connect error path in
mptcp_pm_nl_subflow_create_doit(). It sets is_new in one pm.lock critical
section and acts on it in a later one:

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
    ...
	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
						       &is_new);
    ...
	if (err) {
		...
		if (is_new) {
			spin_lock_bh(&msk->pm.lock);
			mptcp_userspace_pm_delete_local_addr(msk, &entry);
			spin_unlock_bh(&msk->pm.lock);
		}
	}
}

The delete looks the entry up again with mptcp_userspace_pm_lookup_addr(),
which matches by address and wildcard port. It does not use the pointer
that was inserted.

Here is a possible sequence. The daemon sends SUBFLOW_CREATE with id 0
before the CREATED event. The port is forced to 0, no ID0 entry exists
yet, so (X, port 0, id 0) is inserted and is_new is set.

Before pm.lock is taken again, the initial handshake completes:

mptcp_finish_connect()
  mptcp_pm_new_connection()
    mptcp_pm_userspace_created()

and that function finds the daemon's entry and skips adding its own:

	/* The userspace daemon might have already added an ID0 entry */
	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
		goto out;

__mptcp_subflow_connect() then fails. In this timing it can fail with
-ENOTCONN from the !mptcp_is_fully_established(sk) check, or it can fail
with a bind or connect error. The error path then deletes the ID0 entry,
and with this patch it is unlinked and freed.

mptcp_pm_userspace_created() does not run again for this msk, so the
connection is left without an ID0 entry. A later MPTCP_PM_CMD_REMOVE with
id 0 hits the !match branch in mptcp_pm_nl_remove_doit() and returns
-EINVAL. No RM_ADDR is sent for ID0, which is the same symptom this patch
is meant to fix.

This also seems to contradict this part of the commit message:

    This
    helper is now only used for new entries, when a subflow cannot be
    created: no need to keep an exception for the initial ID0 entry, nor to
    add a refcount for the addresses used by multiple subflows.

It also contradicts the earlier "mptcp: pm: userspace: properly handle the
ID0 case" patch in this series. That patch says a daemon-added ID0 entry
created before the "created" event is kept. The note below the cut line
mentions this window, but the commit message does not.

Would it work to delete exactly the entry that was inserted? For example,
append could return the pointer, or the delete could match both ID and
address. Another option is to keep a guard so this path never removes a
live ID0 entry.

>  	return 0;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce%40kernel.org
