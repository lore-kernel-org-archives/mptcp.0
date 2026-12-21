Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874447;
	b=Pi2sRkiDxD3ruMfNYeFAkqpcfb9S/yKXpLU3OcF7H3cgM/PvgEXiiySJw8GucbX+1mol
	 F7F82EmkvHUYE4mBno8Hz0orcqDgjvnuK52/s++wAszSXMsYyoE9Gg1dC/1UQbVVo1Qqa
	 5mEoDPGEMCBDvKyRC5xkeFe2z/1TN7DyBei0ToRF7hNdnM3+iFh6mmWAgW+vmD04Mm3BV
	 21YwJJBoqD57TCixa/UC29BmbNr2A46v+D+cPgMR1kou2UCp+foDUs1kLDIzAnp8VvuMi
	 GVmSZIgY86kXl6QA5722nXkFawbXYdAo/9YhAgsj3GIBy8BDYX3L65bIucFwLWNWrGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874447;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=ZfHkThJ+SeCUAocbflkrBZ4rfU4LMeLAt2460qpn+rU=;
	b=5iukJzB3zcXgUKAGIb7KfCejoMdK2v8T7wwQuI0m5JPlSHiUvZho0XlGrg0inDY2eD+3
	 gRP7voSA/WDwCnHHEdrZVfFCQU1fCpW7T7zoMJtWrG4QFIaKVmBIkAoIoUfhx8aTY9G71
	 QGuzOoi4PRdUA3vQ4ruu6VduAs6Evsny/qjcVnFTkMk1OywzDp/H+ApI3eu7cS7wV2Zfx
	 WCdC28InuGn0e4+BwbtTyvjiV1ElxTmggJqz3qM+IebDsKVZUO74wmA4rL4lnQSgd+Tpm
	 9S+3URFPYA5YVbCt4zvOW+X2dRZUqEncouu3EYxU8dsmfZqKTsPrBL+W9dDS2cjtamw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
Received: from sender6-pp-e109.zoho.com (sender6-pp-e109.zoho.com [165.173.180.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56865606F156
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 17:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56865606F156
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1797874441; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=hW2V6YNTrevUoeOig7QEu7q0l3RynoAW+/GmZD0sBXP9hUnpR5KOy8KS2Ltn3PnCzIYE2OHFSajB+MZ+gc1ndVLt9jGWBDffygMK3e0g0EM9zAv6xjNfmVOV+ovPw7AYhmw5ZlzseKjuGTbUTYqBBrFduLtoh/2n+yQftrZ4C6s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797874441; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ZfHkThJ+SeCUAocbflkrBZ4rfU4LMeLAt2460qpn+rU=; 
	b=DxF4PSfvyxeX6mLSX4PocbyeLxv88xMgWjSlRLdBKGwXSTGH21LUuJzUYFJkLaAmzDJkF/yvVBNathschPwhEe5GfDPLQBGWx5omp3BQBbhtwt8C9wDqhkgjAU1oibjDYL/ipR0uJg25SRoVbrmvZjqYw4QRR6AAXmQCZabpkdQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=shardul.b@mpiricsoftware.com;
	dmarc=pass header.from=<shardul.b@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=DWZS0X2t617pDg5niReGPyMKhqGQ5TSntXlRUoBAjuisLCTsZqB1a8t8T5UHq0T5JTnGLfNIDMsKUUQC4T9MKI6E6z6ZoMtuQRE0dCWEZkju9CUoIhSX2iWJyni9qgWEG4g9VbpjhPnTe/JCbaIjayJ28bKJpJ6hpII9hgC7UZQ=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=ZfHkThJ+SeCUAocbflkrBZ4rfU4LMeLAt2460qpn+rU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797874440684292.5065445719066;
	Mon, 21 Dec 2026 09:34:00 -0800 (PST)
Message-ID: <d00b7e6ebe3b549b1a8dba86be81d2533036ada7.camel@mpiricsoftware.com>
Subject: Re: [PATCH mptcp-next v5 0/4] mptcp: sched: penalise a slow subflow
From: Shardul Bankar <shardul.b@mpiricsoftware.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev, Janak Patel <janak@mpiric.us>, Kalpan Jani
	 <kalpan.jani@mpiricsoftware.com>, Abdul Wasey <w453y.me@gmail.com>
Date: Mon, 21 Dec 2026 23:03:51 +0530
In-Reply-To: <9cca8a68-fdcd-478c-b64c-ab6e79223e7e@kernel.org>
References: 
	<20261028-mptcp_penalise_send_v2-v5-0-32fb379ce117@mpiricsoftware.com>
	 <7da5435c-bddf-4134-8fa7-1df661fa1046@kernel.org>
	 <81edb1804fcc5a5ebc1432e73740546fcb4af431.camel@mpiricsoftware.com>
	 <5790389f-3542-4f4f-9085-70d219e4cfbf@kernel.org>
	 <9cca8a68-fdcd-478c-b64c-ab6e79223e7e@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.44.4-0ubuntu2.1 
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ZohoMailClient: External

On Wed, 2026-12-16 at 11:24 +0100, Matthieu Baerts wrote:
> Hi Shardul,
>=20
> On 04/11/2026 12:46, Matthieu Baerts wrote:
> > On 04/11/2026 11:08, Shardul Bankar wrote:
> > > On Mon, 2026-11-02 at 19:37 +0100, Matthieu Baerts wrote:
> > > > Hi Shardul,
> > > >=20
> > > > On 28/10/2026 12:15, Shardul Bankar wrote:
> > > > > A subflow that is slow relative to the others can soak up
> > > > > connection
> > > > > resources and cause head-of-line blocking of the aggregate
> > > > > stream.
> > > > > This
> > > > > series lets the packet scheduler send less than such a
> > > > > subflow's
> > > > > congestion window by halving it, and leaves the congestion
> > > > > control
> > > > > to
> > > > > raise it again. It implements issue #345 [1]. This is a
> > > > > deliberately
> > > > > simple first form.
> > > > >=20
> > > > > - Patch 1: a prerequisite fix. The scheduler truncates the
> > > > > pacing
> > > > > rate to a
> > > > > =C2=A0 u32, which skews subflow selection on fast paths (Fixes).
> > > > > - Patch 2: penalise a slow subflow by halving its cwnd,
> > > > > triggered
> > > > > on its
> > > > > =C2=A0 pacing rate and gated on the fast path being cwnd-limited.
> > > > > - Patch 3: skip the penalty when the transfer is receive-
> > > > > window-
> > > > > limited,
> > > > > =C2=A0 where it would otherwise slow the transfer.
> > > > > - Patch 4: MPTcpExt counters and a dedicated
> > > > > mptcp_subflow_penalise
> > > > > =C2=A0 tracepoint for observability.
> > > > >=20
> > > > > Validation, baseline versus this series (test helper, its
> > > > > run_matrix.sh
> > > > > base-vs-patch driver, and run steps are in [2]):
> > > > > - No regression in the mptcp selftests.
> > > > > - No regression versus baseline across the buffer-limited
> > > > > transfers
> > > > > =C2=A0 (send-buffer, receive-window, both, sndbuf>rcvbuf): the
> > > > > two-path
> > > > > completion
> > > > > =C2=A0 time with the penalty enabled matches the unpatched kernel=
.
> > > > > Where
> > > > > the
> > > > > =C2=A0 slow subflow is beneficial (send-buffer-limited), the two-
> > > > > path
> > > > > transfer
> > > > > =C2=A0 stays faster than the fast path alone.
> > > > > - Patch 3's gate keeps the penalty from firing when receive-
> > > > > window-
> > > > > limited,
> > > > > =C2=A0 where halving cwnd would slow the transfer.
> > > > > - With a bufferbloated slow path, the penalty roughly halves
> > > > > the
> > > > > slow path's
> > > > > =C2=A0 queueing latency (subflow srtt), with the transfer time
> > > > > unchanged. It does
> > > > > =C2=A0 not reduce the aggregate out-of-order volume or move data
> > > > > off the
> > > > > slow
> > > > > =C2=A0 path; that is the role of issue #332 [3], and the two are
> > > > > complementary.
> > > > > - The conditions above do not catch one case: with the
> > > > > buffers left
> > > > > to
> > > > > =C2=A0 autotuning and a subflow that is slow because of latency
> > > > > rather
> > > > > than limited
> > > > > =C2=A0 bandwidth, penalising it costs throughput, and the cost
> > > > > grows as
> > > > > the added
> > > > > =C2=A0 delay grows.
> > > > >=20
> > > > > Used LLM for design, review, coding assistance.
> > > > >=20
> > > > > [1]
> > > > > https://github.com/multipath-tcp/mptcp_net-next/issues/345
> > > > > [2]
> > > > > https://github.com/shardulsdk-mpiric/linux/blob/e0f78406d921/tool=
s/testing/selftests/net/mptcp/mptcp_sched_penalise.sh
> > > > > =C2=A0=C2=A0=C2=A0 (run_matrix.sh + runs.conf are alongside it in=
 the same
> > > > > directory)
> > > > > [3]
> > > > > https://github.com/multipath-tcp/mptcp_net-next/issues/332
> > > > >=20
> > > > > Changes in v5:
> > > > > - Rebased on the current export; no code change.
> > > > > - Dropped the Assisted-by tags, which the kernel docs no
> > > > > longer
> > > > > describe;
> > > > > =C2=A0 tool use is noted in this cover letter instead.
> > > > > - Collected Abdul Wasey's Tested-by, thanks:
> > > > > =C2=A0
> > > > > https://lore.kernel.org/all/20261025192320.1831707-1-w453y.me@gma=
il.com/
> > > > > - Link to v4:
> > > > > https://patch.msgid.link/20260911-mptcp_penalise_send_v2-v4-0-820=
f2be4a8fe@mpiricsoftware.com
> > > >=20
> > > > Thank you for the new version!
> > > >=20
> > > > I just noticed that Abdul's v2 series that I recently sent [1]
> > > > didn't
> > > > get reviewed by Clashiko because it doesn't support dependences
> > > > yet
> > > > (Sashiko does) [2]. Just to avoid both working on the same
> > > > thing: are
> > > > you already working on a new version addressing / rejecting the
> > > > last
> > > > review comments sent here? No rush at all, but if you didn't
> > > > start
> > > > yet,
> > > > and you prefer me to look at it, I can try to do that this
> > > > week. I
> > > > would
> > > > then send a version including your patches with fixes (if I
> > > > can) and
> > > > the
> > > > ones I recently sent. Otherwise, there is no urgency, and I can
> > > > wait.
> > > >=20
> > >=20
> > > Hi Matt,
> > >=20
> > > Thank you for the offer. I have not started on a new version yet,
> > > so
> > > please go ahead and include my patches in your series, with the
> > > fixes
> > > you think are needed. Feel free to reach out if I can help with
> > > anything.
> >=20
> > OK, I will do that when I can while I still have my lab setup and a
> > "fresh" context.
>=20
> While working on the new version I mentioned (in parallel with tons
> of
> fixes, hence being even slowlier here...), I found out a technique
> that
> seems simpler, and more efficient. In very short, allocating the same
> time to send for each subflow. By doing that, we no longer need to
> penalise slow subflows, which is a bit more complex, and only work
> with
> some TCP CC, but not all.
>=20
> What I suggest is quite a different approach from the penalisation,
> but
> I don't think I would have gone into that direction without your
> series.
> So I added your co-dev-by + SoB tags on my (single) patch. Is it OK?
> (You can still object when I will send it). I also kept your
> prerequisite fix with you as author, only addressing Clashiko's
> reports.
>=20
> Cheers,
> Matt

Hi Matt,

Yes, that is fine by me: please go ahead with the Co-developed-by and
Signed-off-by tags. Thank you for the credit.

Allocating the same send time to each subflow sounds like a cleaner
direction than penalising the cwnd, and I am glad the series was useful
in getting there. Thanks also for carrying the prerequisite fix along
with the fixes for the reports on it.

Feel free to reach out if I can help with anything.

Cheers,
Shardul
