Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766741;
	b=vHs4wgzScogl8Yf2WskM/0S6D0go/2baxb2fzra25VVCV2MYRTj5mVNraAZN6NJPunQs
	 3NhWrYscO5D6uXFIB20LCVtaGMEKpC/cscRhvpze4gYe4wTBmrdYPJDJo4e6RRs0lShlT
	 VdVcTsgD2Per6FwEgubYvqllBHRGR87aZoUUg3D1YBTVVVQZOfcmikulApV7cOEwVU+T+
	 A7hyN65Zyos6P/hgJsFAg3EZaWnh6fkVoouHx2fuO4sBzDwD6moyZ0kgXz2kVGJxkYP0x
	 94mx6KEXScKkC1tb3r9mjY8Tg0GW3NpKEqYshZG235+yyhMYwZMBHhJ2QayKTECszfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766741;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ki1d+wbIsSG35wTXmKWK+7EtzcLTPdDDTSUiD0CjQQA=;
	b=Rn6ObDIpOHrSI0Tc+1K6buuIuuDnZ7z1WBirisoB+66SmqwtDJ+AdKg9Hfa0DoXWSwse
	 ZuMZLe1Q0znrU6NvPMC5OyIw/gERPgTHnhzOAAQzFvGwdckbQa0VtVAh1iysnQ0JT8qGR
	 mF/hSTBtaqHMXHQsfVDisdiyZTYpVZwFsNM7nL1AUnOuNJdf+D+C+z4sfW5gzgzDsyX8O
	 dc8YnCwV+6Q9jvm/ffg/93eyWlPYWP16hfD3hRB6hv/T+Y5hbLBlv/0M8WUug97VuBrLj
	 8wEA1eqfOc82kSIRsTn9liq8KXbBehe59exUOwN/8XIKlgzMOafsSZ76VBP40UAt3mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOnyhbhq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E70606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOnyhbhq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C64B1F000DD;
	Sun, 20 Dec 2026 11:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766741;
	bh=ki1d+wbIsSG35wTXmKWK+7EtzcLTPdDDTSUiD0CjQQA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nOnyhbhqCxrsIHeFZknYFs+2dLXYH0EbaDhudLPJcyT3I0JmVe0bXRtSNRC6rSt2p
	 PYBQiFKGJiYOL/+gbFyB7N1MAgyzoXuxmA9JZH8K2P2mOSi1HKnozLwQkS5ZsUqIjP
	 WtlrfK0xvLSoU6cQKDluue+F3g7bbCJM2iu7+O+3P9czwmAuLpMNHniz2myg5JSq5t
	 jJiaFdeTIY1jkxkHIp5PtUcXYoXm8pKIxhjY68NSIUv6dF+0YxK5oSmwTaK2ZnpXYH
	 sqNrRJ/v11Rc751Xq0ApNnkeQDvTfujV/DV3c5ncGtYKpLNu0TslKgKFZC/WHOUCnZ
	 39jrQniLDDAbw==
Subject: Re: [PATCH mptcp-net v6 06/15] mptcp: pm: userspace: no ID0 exception
 for RM_ADDR
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sun, 20 Dec 2026 11:39:00 +0000
Message-ID: <179776674090.3145.4704644717096307137@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-6-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-6-97023dab5c3e@kernel.org>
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

- [Low] The commit message says the only behaviour change from removing
  the ID0 exception is the memory-pressure case, where the initial ID0…

--

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This commit removes mptcp_userspace_pm_remove_id_zero_address(). An
MPTCP_PM_CMD_REMOVE request for local ID 0 now goes through the same
lookup and removal path in mptcp_pm_nl_remove_doit() as any other ID. It
relies on the ID0 entry now being added to the userspace PM local address
list when the connection is created.

> The only difference is when the ID0 entry could not be allocated, in
> memory pressure: removing the ID0 is then refused, while a RM_ADDR was
> sent before. This should be rare, and it only affects the linked
> connection.

[Severity: Low]

Is "the only difference" accurate here? ID 0 now goes through
mptcp_userspace_pm_lookup_addr_by_id(), list_del_rcu() and
mptcp_userspace_pm_remove_addr_entry(). That changes the netlink behaviour
in a few cases that have nothing to do with memory pressure.

The condition for sending RM_ADDR is different. The removed code checked
for a subflow with local_id 0:

	mptcp_for_each_subflow(msk, subflow) {
		if (READ_ONCE(subflow->local_id) == 0) {

The new path checks this in mptcp_userspace_pm_remove_addr_entry():

	if (mptcp_pm_announced_remove(msk, &entry->addr))
		anno_nr++;
	else if (!mptcp_pm_has_subflow_saddr(msk, &entry->addr))
		return;

The ID0 entry has port 0, so mptcp_pm_has_subflow_saddr() compares only
the IP.

Say the initial subflow has fully closed. mptcp_subflow_ctx_reset() has
set its local_id to -1, but it stays in conn_list when free_first is not
set. The old code returned -EINVAL in that case. The new code can still
send RM_ADDR 0 if any subflow has a matching source IP. This is only
described below the "---" line.

If no subflow matches the initial IP, the old code returned -EINVAL with
the "address with id 0 not found" extack. Now mptcp_pm_nl_remove_doit()
unlinks and frees the ID0 entry, and mptcp_userspace_pm_remove_addr_entry()
returns early without sending RM_ADDR. The request still reports success
with err = 0.

The ID0 entry is gone after the first request. A second REMOVE or a
GET_ADDR for ID 0 then fails with -EINVAL. Before, repeated REMOVE
requests for ID 0 were accepted as long as a subflow with local_id 0
existed.

New subflows from the initial IP still get local ID 0 from
mptcp_pm_get_local_id(), so that part does not change.

These changes match the "like with other IDs" intent. Since the patch
carries a Fixes: tag and is likely to go to stable, could the commit
message list them instead of naming memory pressure as the only
difference?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e%40kernel.org
