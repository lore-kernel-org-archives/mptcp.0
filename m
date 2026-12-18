Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562090;
	b=b3LfhLatIbNgzK3ox1x5ZYSPe5cSwxQReA1edWjXI+Hz45QU1WP4xd6hAELpFuFoJgYh
	 vqNRyF8vs+L40hRt2J15gGmTxIfRvtE3AAcCVMRgHU2v0tBI3X2TnULAaTK1YQ1+eHNod
	 /Amk3lE3Mf1NvGT4jJphoRvaJvqfiVRrG+0Wu5JeUYo4+LQxTumDrKg+L80U5lBD5aKZ8
	 uj5PCGMwaP+++FcXiA9yL/G4gzLpfj1EZEKFFPbxOTh7LSHmTojar4lzvOt+SmncTKS7F
	 AEZyevCxLZ2gQfpFQmYLsgWXUfD/WmhUkT/DSYixe1FGI9TFQ79cgP37CaTsPEBHIpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562090;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=MCw68SPtPLpBHkG54dWLcEQDT8gvo96+fqNB/Rg76Wg=;
	b=cyMj4EVlpS1qwxMpK+KthjMo5KOEw8mQXC00mjo7kUR+ln5kXjGzY1tv+HWThmeTyaIC
	 xQsBoleaBAjPCO0SoRsEXoKEvDUN04LTEhZxufE4PQD7SNtw1LVtjf0eTMfVtABGd7+Nx
	 SjUSW1cf6oo5StI1WwgAcVIx4FiwCWXBNORMNeONMYkFEAMFWmwDwsNWmUYv5NX3Ocoel
	 XKt32pjGWc8MiJqy3rr/qgYwu2wGsBvKPpccjsv9hpielPdw83u9A2PQ1AYCNdZDFFfA5
	 YZ4YSjDDN6yNVw4dKI0c2HDxaW7LrmKqc4lD30eTWkB0VMMVSDifs61wZoSwWOsw18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DMN0409E;
	arc=none smtp.remote-ip=91.218.175.191
Received: from mta0.migadu.com (out-191.mta0.migadu.com [91.218.175.191])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2597606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 02:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2597606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DMN0409E
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=MCw68SPtPLpBHkG54dWLcEQDT8gvo96+fqNB/Rg76Wg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797562087; v=1; x=1798166887;
 b=DMN0409EB1y13nFppWguUCXqGOoNJSCHndHVTOA5+LG5lT1XsbT1vaZZkD9jzQOS80x5pjmV
 PY2sbrHNzuewdlOOjlboeG8bendPx2BstZSTNhl7jxplgqZrAbebc5Xnq7u9hMjbyc/96HTrkgM
 zhlgDwTguVvxWd7VTZqdB1U0=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4777143d7f158fbb;
	Fri, 18 Dec 2026 02:48:07 +0000
X-Mizu-Trace-ID: 4777143d7f158fbb
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 02:48:07 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: gang.yan@linux.dev
Message-ID: <6c565efd65e6d3affb643d40f889604906312b4c@linux.dev>
TLS-Required: No
Subject: Re: [PATCH mptcp-net v10 1/2] mptcp: pm: in-kernel: fullmesh: skip
 closed subflows
To: "Matthieu Baerts" <matttbe@kernel.org>
Cc: "Abdul Wasey" <w453y.me@gmail.com>, mptcp@lists.linux.dev, "Mohit P.
 Tahiliani" <tahiliani@nitk.edu.in>
In-Reply-To: <f8aff736-8d38-4889-b244-d5f9cb99589a@kernel.org>
References: <20261127213756.4154872-1-w453y.me@gmail.com>
 <20261127213756.4154872-2-w453y.me@gmail.com>
 <46df7273bf182ac9e1666c706d3f56d3af8d0b59@linux.dev>
 <f8aff736-8d38-4889-b244-d5f9cb99589a@kernel.org>

December 16, 2026 at 6:14 PM, "Matthieu Baerts" <matttbe@kernel.org mailt=
o:matttbe@kernel.org?to=3D%22Matthieu%20Baerts%22%20%3Cmatttbe%40kernel.o=
rg%3E > wrote:


>=20
>=20Hi Gang,
>=20
>=20On 28/11/2026 01:02, gang.yan@linux.dev wrote:
>=20
>=20>=20
>=20> Reviewed-by: Gang Yan <yangang@kylinos.cn>
> >=20
>=20Thank you for the review. FYI, I'm not supposed to accept a tag for
> another address than the one of the sender. Of course, here I know they
> are the same, so I added them, but it might not work on other ML.
>=20
Hi=20Matt,

Thanks for the suggestion and sorry for the late reply.

I checked with Hangbin, and he uses a .mailmap entry to identify the
two email addresses as belonging to the same person.

I will add my entry the same way, and would be grateful if you could
review it when you have time.

Thanks
Gang

> (I don't know if adding an entry in .mailmap would help, ideally you
> should send such email with your @kylinos email address I suppose. Mayb=
e
> check with Hangbin to see what he does.)
>=20
>=20Cheers,
> Matt
> --=20
>=20Sponsored by the NGI0 Core fund.
>
