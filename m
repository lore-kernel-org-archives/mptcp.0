Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856312;
	b=T8B7TGVSctwGCIGNiu/mgkGO/APzFwrTs8xnTrEf7W0wT/NWjB84h9jBlmoCeqDthSpy
	 eALpUbDK4In0U/HMinnDyF/mLmZMBinoKRuGZVOyWm941URR6reJavn5G4g73dRIFhz1q
	 h9eABn4WP14Nrs3Z1rhPlLRSIBobp4RKZET+LI7t9FwO9HBCLXEoaRp0C3U8Y+89WT5o0
	 q4EJZKYKvNZ4tEkGTvKSuew3fZAvYgMGxGpD6h+mIXNoJJEHF3yuJMNw0ssszFuuGuQ/i
	 XmF4SjvZ3Im023Rn3ct58sjXfv4BkFo8eR2u4qVHoHWUPbp/UrdSHOrMJgqfDtOo05w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856312;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=TyfOqpzVkIHdUS4DUqnpqMpe6MSL3/HYNituri2/Lxg=;
	b=h+g14MUGxMoOcpqR550xDI9VjGz3cYu62qUMNKncKtLBf8R41W2J4GgnlWv3mbgPyeIz
	 oSk7ERKjnCpTdRUqwu9Ant3PuQBjs9Nrrqx7YM7ZXYzFFL6o++9kNECPYjKFWOFsfwX3R
	 qGIJ80Nt/1/rYmPfvIyVQNCKLv5U1cjISxzFLp7u1bLnzWwLKhdkvQKLGaFnF5ZtC6nCt
	 IfN1xZ8rC6Uxjk7Rr9JonR1IhCKQ4rgMJCl67St7fQX8imy3dDaBHA4d5s9i8YP7eW0NA
	 GGJsbfK1txX5qxvSg8WyZlUyJ+G3LeZP6cYy3kyWGlMxJIksK3i4PTcZxoN0Jvh2KZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CaaMZ20K;
	arc=none smtp.remote-ip=91.218.175.216
Received: from mta0.migadu.com (out-216.mta0.migadu.com [91.218.175.216])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AF9606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 12:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53AF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CaaMZ20K
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=5KrAV80I3LGcad8/dRqXo4z6/D/NAA4hMkEiHMKAamM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797856308; v=1; x=1798461108;
 b=CaaMZ20KUJhDiA56G522HGoUN+KFTpwnkgl3qjQdcxOOVxBerOKgBzidhViOPX+xZqXZHtmd
 uI4Li+0rCtteNF7MERFMH4wtfoZ0DFOTOhGN3Le8v7rJ17o9X7s10ZQhHiOgWlV15BgtxoKfbCg
 cUUYqlDKKUwOxO6nN/npyXRk=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1b8229f67ac719ea;
	Mon, 21 Dec 2026 12:31:48 +0000
X-Mizu-Trace-ID: 1b8229f67ac719ea
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNQEVCAY2D7X.1CU9JCRK9296O@alps0.migadu.com>
References: <20261220-mptcp-mib-inval-opt-v6-2-3237397e8bf6@kernel.org>
In-Reply-To: <20261220-mptcp-mib-inval-opt-v6-2-3237397e8bf6@kernel.org>
Subject: Re: [PATCH mptcp-next v6 2/3] mptcp: options: track invalid
 suboptions
Cc: "Gang Yan" <yangang@kylinos.cn>
To: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, "MPTCP Linux"
 <mptcp@lists.linux.dev>
From: <gang.yan@linux.dev>
Date: Mon, 21 Dec 2026 12:31:44 +0000



On 2026/12/20 18:53, Matthieu Baerts (NGI0) wrote:
> Any unexpected suboptions combinations, use of invalid sizes, or
> MP_TCPRST outside a TCP RST are suspicious: either it is coming from a
> buggy host, or an attacker.
>=20
> Better to track that with a new MIB counter.
>=20
> Note that receiving unsupported versions, extensions, IPv6 addresses
> when IPv6 is not supported, more IDs in an RM_ADDR than supported, or a
> DSS next to the MP_CAPABLE in the 3rd ACK, as sent by the
> multipath-tcp.org kernel, can happen, so this part shouldn't be
> considered as invalid.
>=20
> Co-developed-by: Gang Yan <yangang@kylinos.cn>
> Signed-off-by: Gang Yan <yangang@kylinos.cn>
> Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> ---
> v6:
>  - A DSS next to the MP_CAPABLE in the 3rd ACK is not invalid: sent by
>    the multipath-tcp.org kernel with MPTCPv1. (Clashiko)

Hi Matt,

Sorry for the long delay in following up on the packetdrill tests. I accide=
ntally
closed the original PR and unfortunately lost track of the discussion.

I have now opened a new PR based on v6:

https://github.com/multipath-tcp/packetdrill/pull/219

I added MIB checks to the existing packetdrill tests. If additional packetd=
rill
tests are needed to cover new scenarios, I would be happy to add them.

Best regards,
Gang

>=20
