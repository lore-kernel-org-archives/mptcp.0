Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798029341;
	b=zyfEgz8xy6jiIlski38BBxCAYaxCtNuqCZF0yT5fN+1Yh99Uhv4r31/xKj6K5ZQtqpwl
	 WPIp15EAayqOuOVHrE7oInLIk9NqIedhkyHCIYS7U0xmV7WgMwOYSmR10IZN/1EP8SFlo
	 Abu77L+nezlyp9qv03FltrrqfXVKPj4/6VMifDMZ80dz+tbKQ8XasYptsTZgCI0YjoY0B
	 RT6Pp7IYsvPlgrzbRUmNx7mS3nUBru4+OwS+mt8qe13jURVwH79QTjNEtgtXZ7yIGwkFu
	 WcqnLxSMvFJGeVc9wHmgbWEW/ohXq00bYHfJ3a3NHcHpSNtwdkl+dal9I5VuX/NqiNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029341;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=Vg/aaHgGk4KU5fEfRgOOsIuQmcgVrgbl9R54SVngyqQ=;
	b=iAJg/+SRPNmZ8UNPe5mqnAHwjWqjWKXbS2YGgbxheXTxLXh0tUKZbNQCKyQ34ClW/k0p
	 uLw+F+RZc+AwXs3OVxGsQNo6sjwxvxNQ8PiQBq2LkhM/g+L3pMSDUGN039rtays2JIILq
	 TEeqWwR3sakhUTzLv/k7QMBEpqnS8L1XGtBZ7CJwheiYKcbl7lewZDL6dJVDNERsUty1Y
	 f982cykE4AoqoKHyuEZo8zwIV+i/HjcUJusd8o5py375SmRNmBzzSQtgOBcKXzWntuXSb
	 +QzAZ5oPc0dFTUUWJdkKJIiBqgdW8Ih4TQC2hEJOk7zTKifkdEQrHKKHipN49EyWBcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
Received: from sender5-pp-e108.zoho.com (sender5-pp-e108.zoho.com [165.173.182.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6D8606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 12:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1798029334; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GXy8guaw+agUe9jDK7Xpw2CcFKUtmIA8/iSc86CoVzhLwW93JKBSFVoxlz2yvZS3NPihxb6Xf0Cp3Z5Eo0OUZgCFcl4TpPQ1yja3+nK3cNJAYYYsdz0/41ywvXlILpRHlClZkcu2jvpoxDwMmjvy9FE1Why5mxQZBtLfM3Z/EB8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798029334; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Vg/aaHgGk4KU5fEfRgOOsIuQmcgVrgbl9R54SVngyqQ=; 
	b=Db7aH8Fk+UNNvRY5AkOejJCqIeuiw8tZOc/6IWPVtl+ZMQEXmeDmFitqvZQKa9pZPjVcAG7XJzQ37CBSrJE6k4E12HOqVwGvFe0bDZzH90TzuKUItUDzI1d42q0Km0JHYJwuGSQ0Bhv1Sq81J4zWzu32jFksLD4HfewRFem52Zk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=kalpan.jani@mpiricsoftware.com;
	dmarc=pass header.from=<kalpan.jani@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=ub8u9Len2NdAUv6zrPQ0eZ7HjUbKukcuZtksYCIaOM1xLMj7r3/PiEAR9z5YFkofkpwOjrS+MfumCzjcqMyifjrebXAHd4vjERYc++6LkCIy1/fVrsjEa/5quzqK/3Xh133gj3kJTCwcgmL8q7M9j86wp0v7Q25fvC6cCOS2AUM=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=Vg/aaHgGk4KU5fEfRgOOsIuQmcgVrgbl9R54SVngyqQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179802932386074.40814283481984;
	Wed, 23 Dec 2026 04:35:23 -0800 (PST)
From: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
To: mptcp@lists.linux.dev
Cc: shardul.b@mpiricsoftware.com,
	janak@mpiric.us,
	kalpanjani009@gmail.com,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Subject: [PATCH mptcp-next v9 0/2] mptcp: scheduler-controlled subflow avoidance
Date: Wed, 23 Dec 2026 18:05:09 +0530
Message-ID: <20261223123511.2712192-1-kalpan.jani@mpiricsoftware.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

This series introduces a scheduler-owned subflow avoidance flag for
MPTCP BPF schedulers.

The existing stale-subflow mechanism is controlled by the MPTCP core
and is tied to retransmission timeout and receive progress. The
scheduled flag is also unsuitable for persistent scheduler decisions
because the core clears it after each scheduling round.

This series adds a dedicated avoid flag that BPF struct_ops schedulers
can control through a new kfunc, mptcp_subflow_set_avoid().

The MPTCP core prefers non-avoided subflows during send and
retransmission selection, while preserving active/backup selection
priority. Avoided subflows remain available when no preferred
alternative exists.

The second patch adds a BPF struct_ops selftest and test helpers to
verify scheduler-controlled avoidance across scheduling rounds.

Changes in v9:
- Normalize the avoid kfunc argument before storing the Boolean flag.
- Exercise core-side filtering of avoided BPF scheduler selections.
- Verify persistent avoid state across scheduling rounds.
- Collect per-subflow statistics in the selftest.

Testing:
- mptcp/avoid: PASS.
- mptcp/burst: FAIL, BPF verifier rejects bpf_burst_get_send.
- BPF selftest build completed with PERMISSIVE=1.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/349

Kalpan Jani (2):
  mptcp: sched: add subflow avoid flag for BPF schedulers
  selftests: mptcp: bpf: exercise subflow avoidance

Signed-off-by: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
---
